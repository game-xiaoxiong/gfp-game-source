'use strict';
// =============================================================================
// 《功夫派》完全离线 · 里程碑1：本地资源服务器 + 登录桩
// 职责：
//   1. 本地优先服务真实 gfp 资源（swf/ 根 + swf/res + config + cdn-cache）
//   2. 缺失文件从活的 CDN http://gf.61.com 代理并缓存到 cdn-cache/（先凑通）
//   3. version/Server.xml 改写：登录/游戏服务器全部指向 127.0.0.1:<stubPort>
//   4. /ip.txt 返回改写版（登录服务器列表 → 本地桩）
// 用法: node server.js <stubPort> [port]   （port=0 随机，stdout 打印 PORT=）
// =============================================================================

const http = require('http');
const fs = require('fs');
const path = require('path');

const config = require('./config');
const logger = require('./logger');
logger.configure({ level: config.logLevel, file: path.join(__dirname, config.logFile) });

const ROOT = __dirname;                               // server 目录
const SWF = path.join(ROOT, 'swf');                   // 根 SWF（Client/dll/login）
const SWF_RES = path.join(SWF, 'res');                // 已下载 res/*.swf
const CONFIG = path.join(ROOT, 'config');             // gf.xml/dll.xml/Server.xml/zzz_config
const CACHE = path.join(CONFIG, 'cdn-cache');         // 从 CDN 下载的补缺
const UNPACKED_RES = path.join(ROOT, 'unpacked', 'res'); // 解包 png（暂不用于 swf 请求）
const GAME_HTML = path.join(__dirname, 'game.html');
const CUSTOM_HTML = path.join(__dirname, 'game-custom.html'); // 重制版 AS3 客户端启动页

const CDN = config.cdn;                               // 活的原始 CDN（代理补缺，config.json 可改）

let STUB_PORT = Number(process.argv[2] || config.defaultStubPort || 0);
let HTTP_PORT = (process.argv[3] !== undefined ? Number(process.argv[3]) : config.defaultHttpPort) || 0;

const MIME = {
  '.swf': 'application/x-shockwave-flash',
  '.html': 'text/html; charset=utf-8',
  '.xml': 'application/xml; charset=utf-8',
  '.txt': 'text/plain; charset=utf-8',
  '.js': 'application/javascript; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.png': 'image/png', '.jpg': 'image/jpeg', '.gif': 'image/gif',
  '.mp3': 'audio/mpeg', '.data': 'application/octet-stream', '.map': 'application/octet-stream',
  '.font': 'application/octet-stream', '.bin': 'application/octet-stream', '.svg': 'image/svg+xml'
};
function mime(p) { return MIME[path.extname(p).toLowerCase()] || 'application/octet-stream'; }

function log(m) { logger.info(m); }

// ---- Server.xml 改写：所有 ip→127.0.0.1, 端口→stubPort, http url→本地 ip.txt ----
let REWRITTEN_SERVER_XML = null;
function buildRewrittenServerXml() {
  const orig = path.join(CONFIG, 'Server.xml');
  let xml = fs.readFileSync(orig, 'utf8');
  xml = xml.replace(/ip="[^"]*"/g, 'ip="127.0.0.1"');
  xml = xml.replace(/port="[^"]*"/g, 'port="' + STUB_PORT + '"');
  xml = xml.replace(/url="http:\/\/[^"]*\/ip\.txt"/g, 'url="http://127.0.0.1:__HTTPPORT__/ip.txt"');
  return xml;
}

function rewrittenIpTxt() {
  // 格式: normalIP:port|ctIP:port;port2|cncIP:port;port2
  return '127.0.0.1:' + STUB_PORT + '|127.0.0.1:' + STUB_PORT + ';127.0.0.1:' + STUB_PORT + '|127.0.0.1:' + STUB_PORT + ';127.0.0.1:' + STUB_PORT;
}

// ---- 本地路径解析：请求路径 → 本地文件绝对路径（无则 null）----
function localPath(p) {
  // 去掉查询串
  const rel = p.split('?')[0].replace(/^\//, '');
  if (rel === '' || rel === 'game.html') return GAME_HTML;
  if (rel === 'game-custom.html') return CUSTOM_HTML;
  // M1 数据统一：重制版客户端从 /offline/data/*.json 加载，映射到 shared/data（单一真理源）
  if (rel.startsWith('offline/data/')) {
    return path.join(__dirname, '..', 'shared', 'data', rel.slice('offline/data/'.length));
  }
  // 重制版客户端 SWF 及构建产物（Main.swf 等）
  if (rel.startsWith('offline/build/')) {
    return path.join(__dirname, '..', 'client', 'build', rel.slice('offline/build/'.length));
  }
  // 显式映射
  const map = {
    'Client.swf': path.join(__dirname, 'patch', 'Client-patched.swf'), // OFFLINE-PATCH: in 修复 + onLoginComplete diag
    'ClientAddMaterial.swf': path.join(SWF, 'ClientAddMaterial.swf'),
    'version/gf.xml': path.join(CONFIG, 'gf.xml'),
    'version/zzz_config.txt': path.join(CONFIG, 'zzz_config.txt'),
    'version/Server.xml': null, // 特殊：改写版
    'config/dll.xml': path.join(CONFIG, 'dll.xml'),
    'ip.txt': null // 特殊：改写版
  };
  if (Object.prototype.hasOwnProperty.call(map, rel)) return map[rel];
  // dll/*.swf → swf 根
  // OFFLINE-PATCH(里程碑3)：release 模式 DLLLoader 会 decrypt，优先提供 .enc.swf
  if (rel.startsWith('dll/')) {
    const base = rel.slice(4).replace(/\.swf$/, '');
    const patched = path.join(__dirname, 'patch', base + '.enc.swf');
    if (fs.existsSync(patched)) return patched; // 诊断补丁版（已重新加密）
    const enc = path.join(SWF, base + '.enc.swf');
    if (fs.existsSync(enc)) return enc;
    return path.join(SWF, rel.slice(4));
  }
  // res/login|ui|xml → cdn-cache（已下载）；login 优先用本地 swf/<name>（与 Client.swf 同批次）
  if (rel.startsWith('res/login/')) {
    let name = rel.slice(10);
    // OFFLINE-PATCH: 若相对路径被重复解析（res/login/res/login/...），剥掉前缀
    while (name.startsWith('res/login/')) name = name.slice(10);
    // OFFLINE-PATCH: Login.swf 用补丁版（ClientConfigLogin 自足 + Login/LineInfoLoaderList diag）
    if (name === 'Login.swf') return path.join(__dirname, 'patch', 'Login-patched.swf');
    // OFFLINE-PATCH: LoginPanel.swf 用自动登录版（autoLogin）
    if (name === 'LoginPanel.swf') return path.join(__dirname, 'patch', 'LoginPanel-patched.swf');
    // OFFLINE-PATCH: CharacterSelectPanel.swf 用自动创建角色版（autoCreate）
    if (name === 'CharacterSelectPanel.swf') return path.join(__dirname, 'patch', 'CharacterSelectPanel-patched.swf');
    // OFFLINE-PATCH: firstPage.swf 用自动 startLogin 版（绕开 sendInputEvent 点击抖动）
    if (name === 'firstPage.swf') return path.join(__dirname, 'patch', 'firstPage-patched.swf');
    const local = path.join(SWF, name);
    if (fs.existsSync(local)) return local;
    return path.join(CACHE, 'res__login__' + name);
  }
  // OFFLINE-PATCH(里程碑4)：运行期模块 module/app/*.swf、module/game/*.swf → cdn-cache，缺则代理
  if (rel.startsWith('module/')) {
    const safe = rel.replace(/[\\/:*?"<>|]/g, '__');
    const cached = path.join(CACHE, safe);
    if (fs.existsSync(cached)) return cached;
    return cached; // serveFile 不存在时走代理
  }
  if (rel.startsWith('res/ui/')) return path.join(CACHE, 'res__ui__' + rel.slice(7));
  if (rel.startsWith('res/xml/')) return path.join(CACHE, 'res__xml__' + rel.slice(8));
  // OFFLINE-PATCH(里程碑3)：版本管理 version/version<时间戳>.swf → config/（缺则代理）
  if (/^version\/version\d+\.swf$/.test(rel)) return path.join(CONFIG, rel.slice(8));
  // res/<cat>/... → swf/res（原始 .swf），缺则 cdn-cache 缓存，再缺则代理
  if (rel.startsWith('res/')) {
    const local = path.join(SWF_RES, rel.slice(4));
    if (fs.existsSync(local)) return local;
    const safe = rel.replace(/[\\/:*?"<>|]/g, '__');
    const cached = path.join(CACHE, safe);
    if (fs.existsSync(cached)) return cached;
    return local; // serveFile 不存在时走代理
  }
  return null;
}

function serveFile(res, req, absPath) {
  fs.stat(absPath, (err, st) => {
    if (err || !st.isFile()) { serveProxy(res, req); return; }
    res.writeHead(200, {
      'content-type': mime(absPath), 'content-length': st.size,
      'cache-control': path.extname(absPath) === '.swf' ? 'no-store' : 'no-cache',
      'access-control-allow-origin': '*'
    });
    if (req.method === 'HEAD') { res.end(); return; }
    fs.createReadStream(absPath).pipe(res);
  });
}

// ---- CDN 代理补缺：http://gf.61.com/<path>，200 则缓存到 cdn-cache 并回源 ----
const httpMod = require('http');
function serveProxy(res, req) {
  const target = CDN + req.url;
  log('PROXY ' + req.url);
  const p = httpMod.get(target, (r) => {
    if (r.statusCode !== 200) { res.writeHead(r.statusCode || 404, { 'content-type': 'text/plain' }); res.end('404/upstream: ' + req.url); r.resume(); return; }
    const chunks = [];
    r.on('data', (c) => chunks.push(c));
    r.on('end', () => {
      const body = Buffer.concat(chunks);
      res.writeHead(200, { 'content-type': r.headers['content-type'] || mime(req.url), 'content-length': body.length, 'cache-control': 'no-cache', 'access-control-allow-origin': '*' });
      res.end(body);
      // 缓存（路径 → cdn-cache/<rel 转义>）
      try {
        const rel = req.url.split('?')[0].replace(/^\//, '');
        const safe = rel.replace(/[\\/:*?"<>|]/g, '__');
        fs.writeFileSync(path.join(CACHE, safe), body);
        log('CACHED ' + rel + ' (' + body.length + 'B)');
      } catch (e) {}
    });
  });
  p.on('error', (e) => { res.writeHead(502, { 'content-type': 'text/plain' }); res.end('proxy err: ' + e.message); });
  p.setTimeout(20000, () => { try { p.destroy(); } catch (e) {} });
}

let HTTPPORT = 0;
function handle(req, res) {
  const raw = req.url || '/';
  const u = raw.split('?')[0];
  // M3 权威状态 API（同源 JSON）
  if (u.startsWith('/api/')) {
    let urlObj;
    try { urlObj = new URL(raw, 'http://127.0.0.1'); } catch (e) { urlObj = new URL('/api/', 'http://127.0.0.1'); }
    require('./api').handle(req, res, urlObj).catch((e) => {
      try { res.writeHead(500, { 'content-type': 'application/json' }); res.end(JSON.stringify({ ok: false, reason: 'api_error', message: e.message })); } catch (_) {}
    });
    return;
  }
  // 健康检查（供外部探测/启动脚本使用）
  if (u === '/health') {
    res.writeHead(200, { 'content-type': 'application/json', 'cache-control': 'no-store', 'access-control-allow-origin': '*' });
    res.end(JSON.stringify({ ok: true, stub: STUB_PORT, http: HTTPPORT }));
    return;
  }
  // 浏览器 favicon 请求：静默 204，避免 404 噪声
  if (u === '/favicon.ico') { res.writeHead(204); res.end(); return; }
  if (u === '/' || u === '/game.html') { serveFile(res, req, GAME_HTML); return; }
  if (u === '/version/Server.xml' || u === '/Server.xml') {
    const xml = buildRewrittenServerXml().replace(/__HTTPPORT__/g, String(HTTPPORT));
    res.writeHead(200, { 'content-type': 'application/xml', 'cache-control': 'no-store', 'access-control-allow-origin': '*' });
    res.end(xml);
    return;
  }
  if (u === '/ip.txt') {
    res.writeHead(200, { 'content-type': 'text/plain', 'cache-control': 'no-store', 'access-control-allow-origin': '*' });
    res.end(rewrittenIpTxt());
    return;
  }
  const lp = localPath(u);
  if (lp === null) { // 特殊改写但缺映射（不应到）
    log('MISS ' + u);
    res.writeHead(404, { 'content-type': 'text/plain' }); res.end('404: ' + u); return;
  }
  if (lp) { serveFile(res, req, lp); return; }
  serveProxy(res, req);
}

const server = http.createServer((req, res) => { log((req.method || 'GET') + ' ' + req.url); handle(req, res); });

function listen() {
  return new Promise((resolve) => {
    server.listen(HTTP_PORT, '127.0.0.1', () => {
      HTTPPORT = server.address().port;
      log('gfp offline-live server http://127.0.0.1:' + HTTPPORT + '/game.html  stub=' + STUB_PORT);
      process.stdout.write('PORT=' + HTTPPORT + '\n');
      resolve(HTTPPORT);
    });
  });
}

// 模块用法：start(stubPort[, httpPort]) → Promise<httpPort>；直接运行：node server.js <stubPort> [port]
function start(stubPort, httpPort) {
  if (stubPort) STUB_PORT = Number(stubPort);
  if (httpPort !== undefined) HTTP_PORT = Number(httpPort);
  return listen();
}

// M4 异常兜底：不让单个错误拖垮整个服务
process.on('uncaughtException', (e) => {
  logger.error('uncaughtException: ' + (e && e.stack ? e.stack : e));
});
process.on('unhandledRejection', (e) => {
  logger.error('unhandledRejection: ' + (e && e.stack ? e.stack : e));
});

if (require.main === module) {
  start();
} else {
  module.exports = { server, start };
}

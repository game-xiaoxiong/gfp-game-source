'use strict';
// =============================================================================
// 《功夫派》里程碑1 · Electron 宿主：启动本地协议桩 + 资源服务器 + 真客户端
// 用法: node main.js [秒数]   （默认 90s，到时自动退出；截图到 build-live/）
// 追加参数：
//   --auto     自动尝试登录（sendInputEvent 填账号/密码 + 点登录）
//   --type "account/pwd"   登录账号密码（默认 offline/offline123）
// =============================================================================
const { app, BrowserWindow } = require('electron');
const fs = require('fs');
const path = require('path');
const http = require('http');

const RUNTIME = path.resolve(__dirname, '..', '..', 'maiyatang', 'ElectronHost', 'node_modules', 'electron', 'dist', 'electron.exe');
const OUT = path.resolve(__dirname, 'build-live');
if (!fs.existsSync(OUT)) fs.mkdirSync(OUT, { recursive: true });

// Manual play must not disconnect after the old 90-second smoke-test timeout.
// An explicit numeric CLI argument still provides a bounded run for automation.
const DUR = (() => { const a = process.argv.filter(x => /^\d+$/.test(x)); return a.length ? Number(a[0]) : 3600; })();
const AUTO = process.argv.includes('--auto');
const CRED = (() => { const i = process.argv.indexOf('--type'); return i >= 0 ? process.argv[i + 1].split('/') : ['offline', 'offline123']; })();

const stub = require('./stub');
const serverMod = require('./server');

// ---- Flash PPAPI ----
function findFlash() {
  const cands = [
    // 当前宿主位置（原 maiyatang/ElectronHost 已迁移到 loc-sj/host）
    'V:/labubu/game/loc-sj/host/flash/pepflashplayer.dll',
    path.resolve(__dirname, '..', '..', 'loc-sj', 'host', 'flash', 'pepflashplayer.dll'),
    // 旧位置（兼容保留）
    path.resolve(__dirname, '..', '..', 'maiyatang', 'ElectronHost', 'resources', 'flash', 'pepflashplayer.dll'),
    'E:/labubu/game/maiyatang/ElectronHost/resources/flash/pepflashplayer.dll',
    'E:/labubu/game/maiyatang/ElectronHost/build/小螺蛳粉自动机-win32-ia32/resources/flash/pepflashplayer.dll'
  ];
  for (const c of cands) if (fs.existsSync(c)) return c;
  return null;
}
function flashVer(p) {
  try {
    const dir = path.dirname(p);
    for (const m of [path.join(dir, 'manifest.json'), path.join(path.dirname(dir), 'manifest.json')]) {
      if (fs.existsSync(m)) return JSON.parse(fs.readFileSync(m, 'utf8')).version || null;
    }
    const m = p.match(/pepflashplayer(?:\d+)?_(\d+)_(\d+)_(\d+)_(\d+)\.dll$/);
    if (m) return m.slice(1).join('.');
  } catch (e) {}
  return null;
}

let win = null;
const FLASH = findFlash();
if (FLASH) app.commandLine.appendSwitch('ppapi-flash-path', FLASH);
app.commandLine.appendSwitch('enable-logging', 'stderr');
app.commandLine.appendSwitch('log-file', path.join(__dirname, 'chrome.log'));
app.commandLine.appendSwitch('v', '1');
const v = FLASH ? flashVer(FLASH) : null;
if (v) app.commandLine.appendSwitch('ppapi-flash-version', v);

function shot(name) {
  return win.webContents.capturePage().then(img => {
    const f = path.join(OUT, name);
    fs.writeFileSync(f, img.toPNG());
    console.log('[shot] ' + name);
    return f;
  }).catch(e => console.log('[shot-err] ' + e.message));
}

function click(x, y) {
  const wc = win.webContents;
  try { wc.executeJavaScript('var e=document.getElementById("gf"); if(e){e.focus();} try{window.focus()}catch(_){}'); } catch (e) {}
  win.focus();
  wc.focus();
  wc.sendInputEvent({ type: 'mouseMove', x, y });
  setTimeout(() => {
    wc.sendInputEvent({ type: 'mouseDown', x, y, button: 'left', clickCount: 1 });
    setTimeout(() => wc.sendInputEvent({ type: 'mouseUp', x, y, button: 'left', clickCount: 1 }), 120);
  }, 60);
  console.log('[input] click ' + x + ',' + y);
}
function key(code) {
  const wc = win.webContents;
  // Electron sendInputEvent requires a capitalized key name (e.g. 'J', 'Enter', 'Space').
  const keyCode = typeof code === 'string' && code.length === 1 ? code.toUpperCase() : code;
  wc.sendInputEvent({ type: 'keyDown', keyCode });
  setTimeout(() => wc.sendInputEvent({ type: 'keyUp', keyCode }), 80);
  console.log('[input] key ' + keyCode);
}
function typeText(text) {
  const map = { a: 65, b: 66, c: 67, d: 68, e: 69, f: 70, g: 71, h: 72, i: 73, j: 74, k: 75, l: 76, m: 77, n: 78, o: 79, p: 80, q: 81, r: 82, s: 83, t: 84, u: 85, v: 86, w: 87, x: 88, y: 89, z: 90, '0': 48, '1': 49, '2': 50, '3': 51, '4': 52, '5': 53, '6': 54, '7': 55, '8': 56, '9': 57 };
  for (const ch of text) {
    const code = map[ch.toLowerCase()] || 0;
    if (code) key(code);
    else if (ch === '@') { key(16); key(50); key(16); } // shift+2 (近似)
  }
}

// ---- OFFLINE CONTROL API: local HTTP endpoint to drive the embedded Flash client ----
// GET /probe                     -> AS3 gfpProbe() status
// GET /action?name=&a=&b=        -> AS3 gfpAction(name,a,b)
// GET /send?cmd=&args=1,2,3      -> AS3 gfpSend(cmd,args)
// GET /shot?name=x.png           -> capture screenshot to build-live/
const CONTROL_PORT = Number(process.env.GFP_CONTROL_PORT || 17890);
function startControlApi() {
  const srv = http.createServer((req, res) => {
    let u;
    try { u = new URL(req.url, 'http://127.0.0.1'); } catch (e) { res.writeHead(400); return res.end('bad url'); }
    const q = u.searchParams;
    const wc = win && win.webContents;
    const call = (expr) => {
      if (!wc) return Promise.resolve('NO_WINDOW');
      return wc.executeJavaScript(expr).then(v => String(v)).catch(e => 'ERR:' + e.message);
    };
    const jsStr = (s) => JSON.stringify(s == null ? '' : String(s));
    let p;
    if (u.pathname === '/probe') {
      p = call('(function(){var e=document.getElementById("gf");return e && e.__gfpProbe ? e.__gfpProbe():"NO_API";})()');
    } else if (u.pathname === '/action') {
      p = call('(function(){var e=document.getElementById("gf");return e && e.__gfpAction ? e.__gfpAction(' + jsStr(q.get('name')) + ',' + Number(q.get('a') || 0) + ',' + Number(q.get('b') || 0) + '):"NO_API";})()');
    } else if (u.pathname === '/send') {
      p = call('(function(){var e=document.getElementById("gf");return e && e.__gfpSend ? e.__gfpSend(' + Number(q.get('cmd') || 0) + ',' + jsStr(q.get('args') || '') + '):"NO_API";})()');
    } else if (u.pathname === '/shot') {
      const name = (q.get('name') || 'api.png').replace(/[^A-Za-z0-9_.-]/g, '_');
      p = shot(name).then(() => 'OK ' + name);
    } else {
      res.writeHead(404); return res.end('use /probe | /action | /send | /shot');
    }
    Promise.resolve(p).then(v => { res.writeHead(200, { 'Content-Type': 'text/plain; charset=utf-8' }); res.end(v); })
      .catch(e => { res.writeHead(500); res.end(String(e && e.message || e)); });
  });
  srv.listen(CONTROL_PORT, '127.0.0.1', () => console.log('[gfp-control] http://127.0.0.1:' + CONTROL_PORT));
}

app.whenReady().then(async () => {
  const stubInfo = await stub.startStub(0);
  const httpPort = await serverMod.start(stubInfo.port, 0);
  console.log('[gfp-live] stub=' + stubInfo.port + ' http=' + httpPort);

  win = new BrowserWindow({
    width: 1210, height: 700,
    useContentSize: true,
    webPreferences: { plugins: true, backgroundThrottling: false, nodeIntegration: false }
  });
  win.webContents.on('did-fail-load', (e, code, desc) => console.log('[loadfail]', code, desc));
  win.webContents.on('console-message', (e, lvl, msg, line, src) => console.log('[console] lvl=' + lvl + ' ' + msg + ' @' + src + ':' + line));
  win.webContents.on('render-process-gone', (e, d) => console.log('[render-gone] ' + JSON.stringify(d)));
  win.webContents.on('unresponsive', () => console.log('[unresponsive]'));

  // 自动登录：各阶段由补丁确定性驱动（firstPage 自动 startLogin / LoginPanel 自动登录 /
  // CharacterSelectPanel 自动开创建面板 / CreateCharModel 自动确认）——不再依赖 sendInputEvent 点击
  // 里程碑5：可用 auto.json 自定义自动时间线（不给则走里程碑4 面板自检）
  // 步骤格式：{t:秒, click:[x,y]|null, shot:"文件名"}
  const autoScript = (() => {
    const f = path.join(__dirname, 'auto.json');
    try { return JSON.parse(fs.readFileSync(f, 'utf8')); } catch (e) { return null; }
  })();
  if (AUTO && Array.isArray(autoScript)) {
    for (const s of autoScript) {
      if (s.shot) setTimeout(() => shot(s.shot), s.t * 1000);
      if (s.click) setTimeout(() => click(s.click[0], s.click[1]), s.t * 1000);
      if (s.key) setTimeout(() => key(s.key), s.t * 1000);
    }
    console.log('[auto] script steps=' + autoScript.length);
  } else if (AUTO) {
    // 仅预热焦点（不点击任何按钮，避免干扰补丁流程）
    setTimeout(async () => { click(600, 100); }, 5000);
    setTimeout(async () => { await shot('a_after_start.png'); console.log('[auto] 焦点就绪'); }, 15000);
    // 里程碑4：面板自检（背包 → 技能 → 商城）
    setTimeout(() => click(697, 613), 78000);   // 背包
    setTimeout(() => shot('c_bag.png'), 84000);
    setTimeout(() => click(918, 88), 88000);    // 关背包（X）
    setTimeout(() => click(813, 618), 92000);   // 技能
    setTimeout(() => shot('c_skill.png'), 98000);
    setTimeout(() => click(936, 133), 102000);  // 关技能面板
    setTimeout(() => click(1050, 612), 106000); // 商城
    setTimeout(() => shot('c_mall.png'), 114000);
  }

  // 截图序列
  const timeline = [8, 16, 24, 34, 46, 60, DUR].map((t, i) => ({ t, n: 'shot_' + i + '_' + t + 's.png' }));
  timeline.forEach(s => setTimeout(() => shot(s.n), s.t * 1000));

  // 轮询 stub 协议日志（外部读取）
  setInterval(() => {
    try {
      const logf = path.join(__dirname, 'stub.log');
      if (fs.existsSync(logf)) { /* 已由 stub 写 */ }
    } catch (e) {}
  }, 3000);

  await win.loadURL('http://127.0.0.1:' + httpPort + '/game.html');
  console.log('[gfp-live] loaded ' + 'http://127.0.0.1:' + httpPort + '/game.html');
  startControlApi();
  setTimeout(() => app.quit(), DUR * 1000);
});

app.on('window-all-closed', () => app.quit());

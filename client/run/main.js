const http = require('http');
const fs = require('fs');
const path = require('path');
const os = require('os');
const { app, BrowserWindow } = require('electron');

const GF_ROOT = 'E:/labubu/game/gfp-loc';

// ---------- 本地 HTTP 服务（serve gfp-loc 根，规避 Flash 本地沙箱） ----------
function mime(p) {
  const e = path.extname(p).toLowerCase();
  return { '.swf': 'application/x-shockwave-flash', '.html': 'text/html; charset=utf-8', '.js': 'application/javascript', '.json': 'application/json; charset=utf-8', '.xml': 'application/xml; charset=utf-8', '.png': 'image/png', '.jpg': 'image/jpeg', '.txt': 'text/plain; charset=utf-8', '.as': 'text/plain' }[e] || 'application/octet-stream';
}
function startHttp() {
  return new Promise((resolve) => {
    const server = http.createServer((req, res) => {
      let u;
      try { u = decodeURIComponent(req.url.split('?')[0]); } catch (e) { u = req.url.split('?')[0]; }
      if (u === '/') u = '/offline/run/index.html';
      const file = path.normalize(path.join(GF_ROOT, u));
      // 防目录穿越
      if (!file.startsWith(path.normalize(GF_ROOT))) { res.writeHead(403); res.end('forbidden'); return; }
      fs.readFile(file, (err, data) => {
        if (err) { res.writeHead(404); res.end('not found: ' + u); return; }
        res.writeHead(200, { 'Content-Type': mime(file), 'Access-Control-Allow-Origin': '*', 'Cache-Control': 'no-store, no-cache, must-revalidate' });
        res.end(data);
      });
    });
    server.listen(0, '127.0.0.1', () => resolve(server.address().port));
  });
}

// ---------- Flash PPAPI 插件 ----------
function findFlash() {
  const cands = [
    'E:/labubu/game/maiyatang/ElectronHost/resources/flash/pepflashplayer.dll',
    'E:/labubu/game/maiyatang/ElectronHost/build/小螺蛳粉自动机-win32-ia32/resources/flash/pepflashplayer.dll'
  ];
  for (const c of cands) if (fs.existsSync(c)) return c;
  return null;
}
// 读版本（manifest.json）
function flashVer(p) {
  try {
    const dir = path.dirname(p);
    for (const m of [path.join(dir, 'manifest.json'), path.join(path.dirname(dir), 'manifest.json')]) {
      if (fs.existsSync(m)) { return JSON.parse(fs.readFileSync(m, 'utf8')).version || null; }
    }
    const m = p.match(/pepflashplayer(?:\d+)?_(\d+)_(\d+)_(\d+)_(\d+)\.dll$/);
    if (m) return m.slice(1).join('.');
  } catch (e) {}
  return null;
}

let win = null;
app.commandLine.appendSwitch('ppapi-flash-path', findFlash());
const v = flashVer(findFlash());
if (v) app.commandLine.appendSwitch('ppapi-flash-version', v);

app.whenReady().then(async () => {
  const port = await startHttp();
  win = new BrowserWindow({
    width: 1000, height: 680,
    useContentSize: true,
    webPreferences: { plugins: true, backgroundThrottling: false, nodeIntegration: false }
  });
  win.webContents.on('did-fail-load', (e, code, desc) => console.log('[loadfail]', code, desc));
  win.loadURL('http://127.0.0.1:' + port + '/offline/run/index.html');
  console.log('[gfp] http://127.0.0.1:' + port + '/offline/run/index.html  flash=' + findFlash() + ' v=' + v);
  // 自动截图验证（多个时间点）
  const shots = [
    { at: 8000, name: 'shot_town.png' },    // 主城（接任务前）
    { at: 14000, name: 'shot_task.png' },   // 武圣爷爷对话
    { at: 20000, name: 'shot_dungeon.png' },// 副本打怪
    { at: 30000, name: 'shot_done.png' },   // 回主城交任务
    { at: 50000, name: 'shot_final.png' }   // 观察是否卡住
  ];
  shots.forEach(s => setTimeout(async () => {
    try {
      const img = await win.webContents.capturePage();
      const shot = 'E:/labubu/game/gfp-loc/offline/build/' + s.name;
      fs.writeFileSync(shot, img.toPNG());
      console.log('[gfp] screenshot saved: ' + s.name);
    } catch (e) { console.log('[gfp] shot error: ' + e.message); }
  }, s.at));
  // 轮询 Flash 日志（ExternalInterface -> window.gfpLog -> window.__gfp）
  const logFile = 'E:/labubu/game/gfp-loc/offline/build/gfp-log.txt';
  let seen = 0;
  setInterval(async () => {
    try {
      const arr = await win.webContents.executeJavaScript('window.__gfp || []');
      if (arr.length > seen) {
        const newLines = arr.slice(seen);
        seen = arr.length;
        fs.appendFileSync(logFile, newLines.join('\n') + '\n');
        console.log('[gfp-log] ' + newLines.join(' | '));
      }
    } catch (e) {}
  }, 2000);
  setTimeout(() => app.quit(), 120000);
});
app.on('window-all-closed', () => app.quit());

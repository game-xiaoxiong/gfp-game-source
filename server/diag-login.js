'use strict';
// 临时诊断：直接加载 Login.swf（绕过 Client.swf），看它能否实例化/出错
const { app, BrowserWindow } = require('electron');
const fs = require('fs');
const path = require('path');
const http = require('http');

const GF_ROOT = 'E:/labubu/game/gfp-loc';
const OUT = path.join(__dirname, 'build-live');
if (!fs.existsSync(OUT)) fs.mkdirSync(OUT, { recursive: true });

function mime(p) {
  const e = path.extname(p).toLowerCase();
  return { '.swf': 'application/x-shockwave-flash', '.html': 'text/html; charset=utf-8', '.png': 'image/png', '.xml': 'application/xml', '.txt': 'text/plain', '.mp3': 'audio/mpeg' }[e] || 'application/octet-stream';
}

function findFlash() {
  const c = 'E:/labubu/game/maiyatang/ElectronHost/resources/flash/pepflashplayer.dll';
  return fs.existsSync(c) ? c : null;
}
function flashVer(p) {
  try {
    const m = p.match(/pepflashplayer(\d+)?_(\d+)_(\d+)_(\d+)_(\d+)\.dll$/);
    if (m) return m.slice(1).filter(Boolean).join('.');
  } catch (e) {}
  return null;
}

const server = http.createServer((req, res) => {
  let u = decodeURIComponent((req.url || '/').split('?')[0]);
  if (u === '/') u = '/offline-live/test-loaddiag.html';  // 根路径
  const file = path.normalize(path.join(GF_ROOT, u));
  if (!file.startsWith(GF_ROOT)) { res.writeHead(403); res.end(); return; }
  if (u === '/res/login/Login.swf') {
    // 用补丁版 Login（或原始都行；这里用补丁版观察）
    const p = path.join(__dirname, 'patch', 'Login-patched.swf');
    const b = fs.readFileSync(p);
    res.writeHead(200, { 'content-type': 'application/x-shockwave-flash', 'content-length': b.length });
    res.end(b);
    console.log('[GET] Login.swf -> patched');
    return;
  }
  if (u === '/LoadDiag.swf') {
    const p = path.join(__dirname, 'patch', 'LoadDiag.swf');
    const b = fs.readFileSync(p);
    res.writeHead(200, { 'content-type': 'application/x-shockwave-flash', 'content-length': b.length });
    res.end(b);
    console.log('[GET] LoadDiag.swf');
    return;
  }
  if (!fs.existsSync(file) || !fs.statSync(file).isFile()) {
    res.writeHead(404); res.end(); return;
  }
  const b = fs.readFileSync(file);
  res.writeHead(200, { 'content-type': mime(file), 'content-length': b.length });
  res.end(b);
  console.log('[GET] ' + u);
});

app.commandLine.appendSwitch('ppapi-flash-path', findFlash());
app.commandLine.appendSwitch('ppapi-flash-version', flashVer(findFlash()) || '34.0.0.376');
app.commandLine.appendSwitch('enable-logging', 'stderr');
app.commandLine.appendSwitch('v', '1');

let win = null;
app.whenReady().then(() => {
  server.listen(0, '127.0.0.1', async () => {
    const port = server.address().port;
    win = new BrowserWindow({ width: 980, height: 600, useContentSize: true, webPreferences: { plugins: true, backgroundThrottling: false } });
    win.webContents.on('console-message', (e, lvl, msg, line, src) => console.log('[console] lvl=' + lvl + ' ' + msg));
    win.webContents.on('did-fail-load', (e, code, desc) => console.log('[loadfail]', code, desc));
    win.webContents.on('render-process-gone', (e, d) => console.log('[render-gone]', JSON.stringify(d)));
    await win.loadURL('http://127.0.0.1:' + port + '/');
    console.log('[loaded] root');
    setTimeout(async () => {
      const img = await win.webContents.capturePage();
      fs.writeFileSync(path.join(OUT, 'diag-login.png'), img.toPNG());
      console.log('[shot] diag-login.png');
    }, 12000);
    setTimeout(() => app.quit(), 20000);
  });
});
app.on('window-all-closed', () => app.quit());

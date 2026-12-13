'use strict';
// 重建 patch/ClientAppDLL.enc.swf：在当前补丁版基础上，只 import 指定 src 目录里的 .as
// 用法: node tools/build-app.js <srcDir>      （srcDir 下需为 scripts/com/... 结构）
const fs = require('fs');
const path = require('path');
const { execFileSync } = require('child_process');

const JAVA = 'D:\\path\\jre8\\bin\\java.exe';
const FFDEC = 'D:\\path\\ffdec\\ffdec-cli.jar';
const LIVE = path.resolve(__dirname, '..');
const ROOT = path.resolve(LIVE, '..');
const ENC = path.join(LIVE, 'patch', 'ClientAppDLL.enc.swf');
const TMP = path.join(LIVE, 'build-live');
const HEADER = path.join(ROOT, 'swf', 'ClientAppDLL.enc.swf');

const srcDir = path.resolve(process.argv[2] || '');
if (!process.argv[2] || !fs.existsSync(srcDir)) {
  console.error('usage: node tools/build-app.js <srcDir>');
  process.exit(1);
}

function swapPairs(buf) {
  const n = Math.min(1000, buf.length);
  for (let i = 0; i + 1 < n; i += 2) { const t = buf[i]; buf[i] = buf[i + 1]; buf[i + 1] = t; }
  return buf;
}

const decPath = path.join(TMP, 'app-base-dec.swf');
const outPath = path.join(TMP, 'app-new-dec.swf');

const raw = fs.readFileSync(ENC);
fs.writeFileSync(decPath, swapPairs(Buffer.from(raw.slice(18))));

execFileSync(JAVA, ['-jar', FFDEC, '-importScript', decPath, outPath, srcDir], { stdio: 'inherit' });

const body = swapPairs(Buffer.from(fs.readFileSync(outPath)));
const header = fs.readFileSync(HEADER).slice(0, 18);
fs.writeFileSync(ENC, Buffer.concat([header, body]));
console.log('rebuilt', ENC, header.length + body.length, 'B');

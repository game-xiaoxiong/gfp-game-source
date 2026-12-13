'use strict';
// .enc.swf 加解密（对应 com.gf.swf.decrypt：去 18B 头 + 前 1000B 相邻两两交换）
// 用法:
//   node tools/swfenc.js dec <in.enc.swf> <out.swf>
//   node tools/swfenc.js enc <in.swf> <out.enc.swf> <headerSource.enc.swf>
const fs = require('fs');

function swapPairs(buf) {
  const n = Math.min(1000, buf.length);
  let i = 0;
  while (i < n) {
    if (i + 1 >= n) break;
    const t = buf[i]; buf[i] = buf[i + 1]; buf[i + 1] = t;
    i += 2;
  }
  return buf;
}

const [cmd, a, b, c] = process.argv.slice(2);
if (cmd === 'dec') {
  const raw = fs.readFileSync(a);
  const body = swapPairs(Buffer.from(raw.slice(18)));
  fs.writeFileSync(b, body);
  console.log('dec', a, '->', b, body.length, 'B (header', raw.slice(0, 18).toString('hex'), ')');
} else if (cmd === 'enc') {
  const body = swapPairs(Buffer.from(fs.readFileSync(a)));
  const header = fs.readFileSync(c || 'swf/ClientAppDLL.enc.swf').slice(0, 18);
  fs.writeFileSync(b, Buffer.concat([header, body]));
  console.log('enc', a, '->', b, header.length + body.length, 'B');
} else {
  console.log('usage: dec <in> <out> | enc <in> <out> [headerSrc]');
}

'use strict';
// Scan a SWF for DefineBinaryData tags and report which contain AMF/zlib task config.
const fs = require('fs');
const path = require('path');
const zlib = require('zlib');

const input = process.argv[2] || path.resolve(__dirname, '..', '..', 'swf', 'ClientCoreDLL.swf');
const src = fs.readFileSync(input);
let swf;
if (src.subarray(0, 3).toString('ascii') === 'CWS') {
  swf = Buffer.concat([Buffer.from('FWS'), src.subarray(3, 8), zlib.inflateSync(src.subarray(8))]);
} else swf = src;

const nBits = swf[8] >> 3;
let p = 8 + Math.ceil((5 + 4 * nBits) / 8) + 4;
let count = 0;
while (p + 2 <= swf.length) {
  const header = swf.readUInt16LE(p); p += 2;
  const code = header >> 6;
  let len = header & 0x3f;
  if (len === 0x3f) { if (p + 4 > swf.length) break; len = swf.readUInt32LE(p); p += 4; }
  if (p + len > swf.length) break;
  if (code === 87 && len >= 6) {
    const charID = swf.readUInt16LE(p);
    const data = swf.subarray(p + 6, p + len);
    // Task config: zlib-compressed AMF0 object with a "task" array.
    let probe = null;
    try {
      const un = zlib.inflateSync(data);
      const head = un.subarray(0, 400).toString('latin1');
      if (head.includes('task') || head.includes('TaskConfigInfo')) probe = head.slice(0, 160).replace(/[^\x20-\x7e]/g, '.');
    } catch (e) { /* not zlib */ }
    const ascii = data.subarray(0, 300).toString('latin1');
    if (probe || ascii.includes('TaskConfigInfo') || (ascii.includes('task') && ascii.includes('link'))) {
      console.log(`charID=${charID} len=${data.length} zlibAMF=${!!probe}`);
      if (probe) console.log('  head: ' + probe);
      const out = path.join(path.dirname(input), '..', 'offline-live', 'build-live', `tasks_asset_${charID}.bin`);
      try { fs.mkdirSync(path.dirname(out), { recursive: true }); fs.writeFileSync(out, data); console.log('  saved ' + out); } catch (e) {}
    }
    count++;
  }
  p += len;
  if (code === 0) break;
}
console.log('binaryDataCount=' + count);

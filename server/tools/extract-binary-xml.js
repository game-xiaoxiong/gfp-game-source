'use strict';
const fs = require('fs');
const path = require('path');
const zlib = require('zlib');

const input = process.argv[2];
const outDir = process.argv[3];
if (!input || !outDir) throw new Error('usage: node extract-binary-xml.js <swf> <outDir>');
const src = fs.readFileSync(input);
let swf;
if (src.subarray(0, 3).toString('ascii') === 'CWS') {
  swf = Buffer.concat([Buffer.from('FWS'), src.subarray(3, 8), zlib.inflateSync(src.subarray(8))]);
} else swf = src;
fs.mkdirSync(outDir, { recursive: true });

// SWF header followed by RECT, frame-rate and frame-count, then tagged payload.
const nBits = swf[8] >> 3;
let p = 8 + Math.ceil((5 + 4 * nBits) / 8) + 4;
const candidates = [];
while (p + 2 <= swf.length) {
  const header = swf.readUInt16LE(p); p += 2;
  const code = header >> 6;
  let len = header & 0x3f;
  if (len === 0x3f) { if (p + 4 > swf.length) break; len = swf.readUInt32LE(p); p += 4; }
  if (p + len > swf.length) break;
  if (code === 87 && len >= 6) {
    const charID = swf.readUInt16LE(p);
    const data = swf.subarray(p + 6, p + len);
    const text = data.toString('latin1');
    if (/<[A-Za-z][^>]*>/.test(text) && (text.includes('<Daily') || text.includes('<Summon') || text.includes('<Hatch') || text.includes('<Restriction'))) {
      const out = path.join(outDir, `binary_${charID}_${candidates.length}.xml`);
      fs.writeFileSync(out, Buffer.from(data));
      const utf8 = Buffer.from(data).toString('utf8');
      candidates.push({ charID, length: data.length, out, daily: text.includes('<Daily') || text.includes('<Restriction'), summon: text.includes('<Summon') });
      console.log(JSON.stringify({ ...candidates[candidates.length - 1], preview: utf8.slice(0, 130).replace(/[\r\n\0]+/g, ' ') }));
    }
  }
  p += len;
  if (code === 0) break;
}
console.log('candidateCount=' + candidates.length);

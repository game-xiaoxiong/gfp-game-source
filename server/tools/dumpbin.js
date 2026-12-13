// dumpbin.js — 提取 SWF 中 DefineBinaryData (tag 87)，按 SymbolClass (tag 76) 名字过滤
// 用法: node tools/dumpbin.js <swf> <keyword> <outFile>
const fs = require('fs');
const zlib = require('zlib');

const [swfPath, keyword, outFile] = process.argv.slice(2);
let buf = fs.readFileSync(swfPath);
const sig = buf.toString('ascii', 0, 3);
if (sig === 'CWS') buf = Buffer.concat([buf.subarray(0, 8), zlib.inflateSync(buf.subarray(8))]);
else if (sig !== 'FWS') { console.error('unknown sig', sig); process.exit(1); }

let off = 8;
const nbits = buf[off] >> 3;
off += Math.ceil((5 + 4 * nbits) / 8);
off += 4; // frameRate + frameCount

const bins = new Map(); // characterId -> data
const symNames = new Map(); // characterId -> class name

while (off + 2 <= buf.length) {
  const h = buf.readUInt16LE(off); off += 2;
  const code = h >> 6;
  let len = h & 0x3f;
  if (len === 0x3f) {
    if (off + 4 > buf.length) break;
    len = buf.readUInt32LE(off); off += 4;
  }
  if (off + len > buf.length) break;

  if (code === 87 && len >= 6) {
    const id = buf.readUInt16LE(off);
    bins.set(id, buf.subarray(off + 6, off + len));
  } else if (code === 76) {
    // ExportAssets: UI16 count, then (UI16 id, string name)...
    let p = off;
    const count = buf.readUInt16LE(p); p += 2;
    for (let i = 0; i < count && p < off + len; i++) {
      const id = buf.readUInt16LE(p); p += 2;
      let e = p; while (e < off + len && buf[e] !== 0) e++;
      symNames.set(id, buf.toString('ascii', p, e));
      p = e + 1;
    }
  } else if (code === 82) {
    // DefineAssets2: UI16 count, then (UI16 id, string className, string name)
    let p = off;
    const count = buf.readUInt16LE(p); p += 2;
    for (let i = 0; i < count && p < off + len; i++) {
      const id = buf.readUInt16LE(p); p += 2;
      let e = p; while (e < off + len && buf[e] !== 0) e++;
      const cls = buf.toString('ascii', p, e); p = e + 1;
      e = p; while (e < off + len && buf[e] !== 0) e++;
      const nm = buf.toString('ascii', p, e); p = e + 1;
      symNames.set(id, cls + '|' + nm);
    }
  }
  off += len;
}

console.log(`DefineBinaryData: ${bins.size}, exported names: ${symNames.size}`);
let found = 0;
for (const [id, data] of bins) {
  const name = symNames.get(id) || '';
  if (name.includes(keyword) || (!name && data.includes(keyword))) {
    found++;
    console.log(`FOUND id=${id} name=${name} (${data.length} B)`);
    if (outFile) {
      fs.writeFileSync(outFile, data);
      console.log('wrote', outFile);
    }
  }
}
if (!found) {
  // 打印所有名字帮助排查
  for (const [id, name] of symNames) console.log(`  sym id=${id} ${name}`);
}

'use strict';
// patch-bin.js — 替换 SWF 中 DefineBinaryData (tag 87) 的指定 id 数据
// 用法: node tools/patch-bin.js <decSwf> <id> <binFile> <outSwf>
const fs = require('fs');
const zlib = require('zlib');

const [inSwf, idStr, binFile, outSwf] = process.argv.slice(2);
const id = Number(idStr);
let buf = fs.readFileSync(inSwf);
const sig = buf.toString('ascii', 0, 3);
let isCws = false;
if (sig === 'CWS') { buf = Buffer.concat([buf.subarray(0, 8), zlib.inflateSync(buf.subarray(8))]); isCws = true; }
else if (sig !== 'FWS') { console.error('unknown sig', sig); process.exit(1); }

const newData = fs.readFileSync(binFile);

// 第一遍：定位 tag 87 id 的偏移（在 tag 头之后，data 起始）
let off = 8;
const nbits = buf[off] >> 3;
off += Math.ceil((5 + 4 * nbits) / 8);
off += 4;

let targetOff = -1, targetLen = -1;
while (off + 2 <= buf.length) {
  const h = buf.readUInt16LE(off);
  const code = h >> 6;
  let len = h & 0x3f;
  let lenField = 2;
  if (len === 0x3f) { len = buf.readUInt32LE(off + 2); lenField = 6; }
  if (off + lenField + len > buf.length) break;
  if (code === 87 && len >= 6 && buf.readUInt16LE(off + lenField) === id) {
    targetOff = off + lenField + 6;  // data 起始
    targetLen = len - 6;             // data 长度
    break;
  }
  off += lenField + len;
}
if (targetOff < 0) { console.error('DefineBinaryData id=' + id + ' not found'); process.exit(1); }
console.log('found id=' + id + ' at ' + targetOff + ' len=' + targetLen + ' -> new ' + newData.length);

// 重建：如果新数据与原数据等长，直接覆写；否则重建整个 buffer（麻烦），
// 这里用「等长覆写」快速路径；不等长则整段重排（tag 长度字段需更新）。
if (newData.length === targetLen) {
  newData.copy(buf, targetOff);
} else {
  // 构造新 buffer：把 tag 87 的数据替换，长度不同需更新 tag 长度字段。
  // 简化：重写整个 tag 为「短长度」或「长格式」。
  // 找 tag 头偏移
  let p = 8;
  const nb = buf[p] >> 3;
  p += Math.ceil((5 + 4 * nb) / 8);
  p += 4;
  let tagHeadOff = -1;
  while (p + 2 <= buf.length) {
    const hh = buf.readUInt16LE(p);
    const cc = hh >> 6;
    let ll = hh & 0x3f;
    let lf = 2;
    if (ll === 0x3f) { ll = buf.readUInt32LE(p + 2); lf = 6; }
    if (p + lf + ll > buf.length) break;
    if (cc === 87 && buf.readUInt16LE(p + lf) === id) { tagHeadOff = p; break; }
    p += lf + ll;
  }
  if (tagHeadOff < 0) { console.error('tag head not found'); process.exit(1); }
  // data 总长 = 6 (id+flags?) + newData.length；tag 的 payload = 6 + newData.length
  const newPayload = 6 + newData.length;
  // 重建整个 buffer：前段(到 tagHeadOff) + 新 tag + 后段(从原 tag 尾开始)
  const oldTagTotal = (() => {
    let q = tagHeadOff;
    const hh = buf.readUInt16LE(q);
    let ll = hh & 0x3f; let lf = 2;
    if (ll === 0x3f) { ll = buf.readUInt32LE(q + 2); lf = 6; }
    return lf + ll;
  })();
  const head = buf.subarray(0, tagHeadOff);
  const tail = buf.subarray(tagHeadOff + oldTagTotal);
  // 新 tag 头
  let tagHdr;
  if (newPayload < 0x3f) {
    tagHdr = Buffer.alloc(2);
    tagHdr.writeUInt16LE((87 << 6) | newPayload, 0);
  } else {
    tagHdr = Buffer.alloc(6);
    tagHdr.writeUInt16LE((87 << 6) | 0x3f, 0);
    tagHdr.writeUInt32LE(newPayload, 2);
  }
  const newTag = Buffer.concat([tagHdr, buf.subarray(targetOff - 6, targetOff), newData]);
  // 注意：原 tag 的 6 字节前缀（id 部分）要保留；newData 替换其后
  const rebuilt = Buffer.concat([head, newTag, tail]);
  buf = rebuilt;
}

// 写回（若原为 CWS 需重新压缩；FWS 直接写）
const outBuf = isCws
  ? Buffer.concat([buf.subarray(0, 8), zlib.deflateSync(buf.subarray(8))])
  : buf;
fs.writeFileSync(outSwf, outBuf);
console.log('wrote', outSwf, outBuf.length, 'B');

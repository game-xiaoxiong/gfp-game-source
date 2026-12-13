'use strict';

// Extract client CoreDLL BinaryData character 152 (SummonXMLInfo) and build
// the subset needed to validate summon-stage evolution and its configured item cost.
const fs = require('fs');
const path = require('path');
const zlib = require('zlib');

const root = path.resolve(__dirname, '..');
const input = process.argv[2] || path.join(root, 'patch', 'ClientCoreDLL.enc.swf');
const output = process.argv[3] || path.join(root, 'summon_config_map.json');
function swapPairs(buf) {
  const n = Math.min(1000, buf.length);
  for (let i = 0; i + 1 < n; i += 2) [buf[i], buf[i + 1]] = [buf[i + 1], buf[i]];
  return buf;
}
const enc = fs.readFileSync(input);
const body = swapPairs(Buffer.from(enc.subarray(18)));
const swf = body.subarray(0, 3).toString('ascii') === 'CWS'
  ? Buffer.concat([Buffer.from('FWS'), body.subarray(3, 8), zlib.inflateSync(body.subarray(8))])
  : body;
const nBits = swf[8] >> 3;
let p = 8 + Math.ceil((5 + 4 * nBits) / 8) + 4;
let xml = null;
while (p + 2 <= swf.length) {
  const tag = swf.readUInt16LE(p); p += 2;
  const code = tag >> 6;
  let len = tag & 0x3f;
  if (len === 0x3f) { if (p + 4 > swf.length) break; len = swf.readUInt32LE(p); p += 4; }
  if (p + len > swf.length) break;
  if (code === 87 && len >= 6 && swf.readUInt16LE(p) === 152) {
    xml = swf.subarray(p + 6, p + len).toString('utf8').replace(/^\uFEFF/, '').replace(/<!--[\s\S]*?-->/g, '');
    break;
  }
  p += len;
  if (code === 0) break;
}
if (!xml || !xml.includes('<Summon')) throw new Error('SummonXMLInfo binary asset 152 not found');
function attrs(text) {
  const out = {};
  for (const m of text.matchAll(/([\w-]+)="([^"]*)"/g)) out[m[1]] = m[2];
  return out;
}
const map = {};
const re = /<Summon\b([^>]*?)(?:\/>|>([\s\S]*?)<\/Summon>)/g;
for (const m of xml.matchAll(re)) {
  const a = attrs(m[1]);
  const id = Number(a.ID);
  if (!Number.isInteger(id) || id <= 0) continue;
  const need = String(a.needItem || '').trim().split(/\s+/).map(Number);
  map[id] = {
    id,
    name: a.Name || '',
    type: Number(a.Type || id),
    lv: Number(a.Lv || 1),
    nextLv: Number(a.NextLv || 0),
    nextID: Number(a.NextID || 0),
    needItem: need[0] || 0,
    needItemCount: need[1] || 0,
    skillGene: Number(a.Skillgene || 0),
    summonSkill: String(a.SummonSkill || ''),
    rageSkill: String(a.rageSkill || ''),
  };
}
const hatches = {};
// Some Desc values contain "->", so match only the attributes needed before Desc.
const hatchRe = /<Hatch\b[^>]*?HatchItem="(\d+)"[^>]*?HatchLv="(\d+)"[^>]*?SummonID="(\d+)"/g;
for (const m of xml.matchAll(hatchRe)) {
  const itemID = Number(m[1]);
  if (!Number.isInteger(itemID) || itemID <= 0) continue;
  hatches[itemID] = { itemID, summonID: Number(m[3] || 0), level: Number(m[2] || 1) };
}
fs.writeFileSync(output, JSON.stringify({ summons: map, hatches }, null, 1), 'utf8');
console.log('summon config entries=' + Object.keys(map).length + ' hatch items=' + Object.keys(hatches).length + ' -> ' + output);

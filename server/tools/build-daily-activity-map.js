'use strict';

// Extract the client's embedded DailyActivityXMLInfo asset (BinaryData character 294)
// and materialize the server's ID -> type/cost/reward table.
const fs = require('fs');
const path = require('path');
const zlib = require('zlib');

const root = path.resolve(__dirname, '..');
const input = process.argv[2] || path.join(root, 'patch', 'ClientCoreDLL.enc.swf');
const output = process.argv[3] || path.join(root, 'daily_activity_map.json');

function swapPairs(buf) {
  const n = Math.min(1000, buf.length);
  for (let i = 0; i + 1 < n; i += 2) [buf[i], buf[i + 1]] = [buf[i + 1], buf[i]];
  return buf;
}

const enc = fs.readFileSync(input);
if (enc.length <= 18) throw new Error('invalid encrypted SWF');
const body = swapPairs(Buffer.from(enc.subarray(18)));
let swf = body;
if (body.subarray(0, 3).toString('ascii') === 'CWS') {
  swf = Buffer.concat([Buffer.from('FWS'), body.subarray(3, 8), zlib.inflateSync(body.subarray(8))]);
}

const nBits = swf[8] >> 3;
let p = 8 + Math.ceil((5 + 4 * nBits) / 8) + 4;
let xml = null;
while (p + 2 <= swf.length) {
  const tag = swf.readUInt16LE(p); p += 2;
  const code = tag >> 6;
  let length = tag & 0x3f;
  if (length === 0x3f) { if (p + 4 > swf.length) break; length = swf.readUInt32LE(p); p += 4; }
  if (p + length > swf.length) break;
  // DefineBinaryData (87): characterID[u16], reserved[u32], bytes[]
  if (code === 87 && length >= 6 && swf.readUInt16LE(p) === 294) {
    xml = swf.subarray(p + 6, p + length).toString('utf8').replace(/^\uFEFF/, '');
    break;
  }
  p += length;
  if (code === 0) break;
}
if (!xml || !xml.includes('<Restriction')) throw new Error('DailyActivityXMLInfo binary asset 294 not found');
xml = xml.replace(/<!--[\s\S]*?-->/g, '');

function attrs(text) {
  const out = {};
  for (const m of text.matchAll(/([\w-]+)="([^"]*)"/g)) out[m[1]] = m[2];
  return out;
}
function parseEntries(body, tag) {
  const result = [];
  const re = new RegExp(`<${tag}\\b([^>]*?)(?:\\/>|>([\\s\\S]*?)<\\/${tag}>)`, 'g');
  for (const m of body.matchAll(re)) {
    const a = attrs(m[1]);
    result.push({
      giveType: Number(a.give_type || 0),
      id: Number(a.give_id || 0),
      count: Number(a.count || 0),
      odds: Number(a.Odds || 0),
      roleType: Number(a.role_type || 0),
    });
  }
  return result;
}

const map = {};
const restrictionRe = /<Restriction\b([^>]*?)(?:\/>|>([\s\S]*?)<\/Restriction>)/g;
for (const m of xml.matchAll(restrictionRe)) {
  const a = attrs(m[1]);
  const id = Number(a.ID);
  if (!Number.isInteger(id) || id < 1) continue;
  const bodyText = m[2] || '';
  map[id] = {
    id,
    type: Number(a.Type || 0),
    restrictFlag: Number(a.Restr_Flag || 0),
    topLimit: Number(a.Toplimit || 0),
    costs: parseEntries(bodyText, 'Cost'),
    rewards: parseEntries(bodyText, 'Reward'),
  };
}
fs.writeFileSync(output, JSON.stringify(map, null, 1), 'utf8');
console.log('daily activity entries=' + Object.keys(map).length + ' -> ' + output);

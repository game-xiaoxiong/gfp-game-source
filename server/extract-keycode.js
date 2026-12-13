'use strict';
const fs = require('fs');
const xml = fs.readFileSync('keycode.xml', 'latin1');
const keys = [];
const re = /<key\b[^>]*\/>/g;
let m;
while ((m = re.exec(xml))) {
  const t = m[0];
  const code = parseInt((t.match(/code="(\d+)"/) || [])[1] || '0', 10);
  const name = (t.match(/name="([^"]*)"/) || [])[1] || '';
  const dataID = parseInt((t.match(/dataID="(\d+)"/) || [])[1] || '0', 10);
  const funcID = parseInt((t.match(/funcID="(\d+)"/) || [])[1] || '0', 10);
  const type = parseInt((t.match(/type="(\d+)"/) || [])[1] || '0', 10);
  keys.push({ code, name, dataID, funcID, type });
}
console.log('total=', keys.length);
// 技能键：type=3 SKILL 或 dataID>=800000
console.log('--- 技能键（dataID>=800000 或 type=3）---');
for (const k of keys) {
  if (k.dataID >= 800000 || k.type === 3) {
    const ch = k.code >= 65 && k.code <= 90 ? String.fromCharCode(k.code) : k.code;
    console.log('code=' + k.code + '(' + ch + ') name=' + k.name + ' dataID=' + k.dataID + ' funcID=' + k.funcID + ' type=' + k.type);
  }
}
console.log('--- 全部键（code,name,dataID,type）---');
for (const k of keys) {
  const ch = k.code >= 65 && k.code <= 90 ? String.fromCharCode(k.code) : (k.code >= 48 && k.code <= 57 ? String.fromCharCode(k.code) : k.code);
  console.log(ch + '(' + k.code + ') name=' + k.name + ' dataID=' + k.dataID + ' funcID=' + k.funcID + ' type=' + k.type);
}

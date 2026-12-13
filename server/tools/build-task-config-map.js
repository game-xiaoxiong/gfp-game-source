'use strict';
// Export the client's embedded task config (TasksXMLInfo: zlib + AMF3 typed objects) to task_config_map.json.
// Parsing mirrors tools/amf3.js readObject2 (traits carry className as first string).
// Usage: node tools/build-task-config-map.js [assetBin] [outJson]
const fs = require('fs');
const path = require('path');
const zlib = require('zlib');

const root = path.resolve(__dirname, '..');
const input = process.argv[2] || path.join(root, 'build-live', 'tasks_asset_228.bin');
const output = process.argv[3] || path.join(root, 'task_config_map.json');
const buf = zlib.inflateSync(fs.readFileSync(input));
let pos = 0;
const strRef = [], objRef = [], traitsRef = [];
const AMF_CLASS = '$class';

function u29() {
  let result = 0;
  for (let i = 0; i < 4; i++) {
    const b = buf[pos++];
    if (i < 3) { result = (result << 7) | (b & 0x7f); if ((b & 0x80) === 0) return result >>> 0; }
    else { result = (result << 8) | b; return result >>> 0; }
  }
  return result >>> 0;
}
function readStr() {
  const u = u29();
  if ((u & 1) === 0) return strRef[u >> 1];
  const len = u >> 1;
  const s = buf.toString('utf8', pos, pos + len); pos += len;
  if (len > 0) strRef.push(s);
  return s;
}
function readDouble() { const d = buf.readDoubleBE(pos); pos += 8; return d; }
function readObject2() {
  const marker = buf[pos++];
  if (marker === 10) {
    const u = u29();
    if ((u & 1) === 0) return objRef[u >> 1];
    let traits;
    if ((u & 2) === 0) {
      traits = traitsRef[u >> 2];
      if (!traits) throw new Error('bad traits ref ' + (u >> 2) + ' at ' + (pos - 1));
    } else {
      const externalizable = (u & 4) !== 0, dynamic = (u & 8) !== 0, count = u >> 4;
      const className = readStr();
      const members = []; for (let i = 0; i < count; i++) members.push(readStr());
      traits = { externalizable, dynamic, members, className };
      traitsRef.push(traits);
    }
    const obj = {};
    if (traits.className) obj[AMF_CLASS] = traits.className;
    objRef.push(obj);
    for (const m of traits.members) obj[m] = readObject2();
    if (traits.dynamic) { for (;;) { const key = readStr(); if (key === '') break; obj[key] = readObject2(); } }
    return obj;
  }
  pos--;
  const m2 = buf[pos++];
  switch (m2) {
    case 0: return undefined; case 1: return null; case 2: return false; case 3: return true;
    case 4: { let v = u29(); if (v > 0x0fffffff) v -= 0x20000000; return v | 0; }
    case 5: return readDouble();
    case 6: return readStr();
    case 8: { const t = readDouble(); u29(); return new Date(t); }
    case 9: {
      const u = u29();
      if ((u & 1) === 0) return objRef[u >> 1];
      const denseLen = u >> 1; const arr = []; objRef.push(arr);
      for (;;) { const key = readStr(); if (key === '') break; arr[key] = readObject2(); }
      for (let i = 0; i < denseLen; i++) arr[i] = readObject2();
      return arr;
    }
    case 12: { const u = u29(); if ((u & 1) === 0) return objRef[u >> 1]; const len = u >> 1; const b = buf.subarray(pos, pos + len); pos += len; objRef.push(b); return b; }
    default: throw new Error('unsupported marker ' + m2 + ' at ' + (pos - 1));
  }
}

let rootObj;
try { rootObj = readObject2(); }
catch (e) {
  const dyn = objRef.find(o => o && typeof o === 'object' && ('task' in o || 'link' in o));
  if (!dyn) { console.error('PARSE FAIL: ' + e.message); process.exit(1); }
  rootObj = dyn;
}

function num(v) { const n = Number(v); return Number.isFinite(n) ? n : 0; }
const tasks = {};
for (const t of (rootObj.task || [])) {
  if (!t) continue;
  const id = num(t.id);
  if (!id) continue;
  const rw = t.rewards || {};
  const fixed = (rw.fixed || []).filter(Boolean).map(r => ({ id: num(r.id), count: num(r.count) })).filter(r => r.id);
  const selected = (rw.selected || []).filter(Boolean).map(r => ({ id: num(r.id), count: num(r.count) })).filter(r => r.id);
  const condList = ((t.condition || {}).conditionList || []).filter(Boolean).map(c => ({
    id: num(c.id), process: String(c.process || ''), params: String(c.params || ''),
    tran: String(c.tran || ''), autoExec: !!c.autoExec, doc: String(c.doc || ''),
  }));
  tasks[id] = {
    id,
    name: String(t.name || ''),
    type: num(t.type),
    taskLevel: num(t.taskLevel),
    roleLevel: num(t.roleLevel),
    nextAccept: num(t.nextAccept),
    cash: num(rw.cash), exp: num(rw.exp),
    fixed, selected,
    parent: t.parent ? { fixed: (t.parent.fixedArr || []).filter(Boolean).map(Number), flexible: (t.parent.flexibleArr || []).filter(Boolean).map(Number) } : null,
    startNpc: num(t.startNpc), endNpc: num(t.endNpc),
    startTran: String(t.startTran || ''), endTran: String(t.endTran || ''),
    autoStartTran: String(t.autoStartTran || ''),
    startTip: String(t.startTip || ''), alert: String(t.alert || ''),
    doc: String(t.doc || ''), endDoc: String(t.endDoc || ''),
    extraStep: String(t.extraStep || ''),
    conditions: condList,
    turnType: num(t.turnType),
    countLimit: String(t.countLimit || ''),
    displayInAcceptable: t.displayInAcceptable !== false,
    displayInAccepted: t.displayInAccepted !== false,
    showAcceptAnimation: !!t.showAcceptAnimation,
  };
}
const links = {};
for (const k of Object.keys(rootObj.link || {})) if (rootObj.link[k] != null) links[k] = rootObj.link[k];
fs.writeFileSync(output, JSON.stringify({ tasks, links }, null, 1), 'utf8');
const ids = Object.keys(tasks).map(Number).sort((a, b) => a - b);
console.log('tasks=' + ids.length + ' links=' + Object.keys(links).length + ' -> ' + output);
// mainline chains: tasks nobody points at via nextAccept, then follow
let chains = 0;
const hasPred = new Set(ids.filter(id => ids.some(p => tasks[p].nextAccept === id)));
for (const id of ids) {
  if (tasks[id].nextAccept && !hasPred.has(id)) {
    let cur = id; const seq = [id];
    while (tasks[cur] && tasks[cur].nextAccept && seq.length < 60) { cur = tasks[cur].nextAccept; seq.push(cur); }
    if (seq.length >= 4) { console.log('chain(' + seq.length + '): ' + seq.join('->')); chains++; }
    if (chains >= 10) break;
  }
}

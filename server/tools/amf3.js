// amf3.js — 最小 AMF3 解析器，导出任务配置（TasksXMLInfo_xmlClass: zlib + AMF3）
// 用法: node tools/amf3.js <bin> [taskId...]
const fs = require('fs');
const zlib = require('zlib');

const buf = zlib.inflateSync(fs.readFileSync(process.argv[2]));
let pos = 0;

// ---- 引用表 ----
const strRef = [];
const objRef = [];   // 已读对象
const traitsRef = [];

function u29() {
  let result = 0;
  for (let i = 0; i < 4; i++) {
    const b = buf[pos++];
    if (i < 3) {
      result = (result << 7) | (b & 0x7f);
      if ((b & 0x80) === 0) return result >>> 0;
    } else {
      result = (result << 8) | b;
      return result >>> 0;
    }
  }
  return result >>> 0;
}

function readStr() {
  const u = u29();
  if ((u & 1) === 0) return strRef[u >> 1];
  const len = u >> 1;
  const s = buf.toString('utf8', pos, pos + len);
  pos += len;
  if (len > 0) strRef.push(s); // AMF3：空字符串不进引用表
  return s;
}

function readDouble() {
  const d = buf.readDoubleBE(pos);
  pos += 8;
  return d;
}

function readObject() {
  const marker = buf[pos++];
  switch (marker) {
    case 0: return undefined;
    case 1: return null;
    case 2: return false;
    case 3: return true;
    case 4: {
      let v = u29();
      if (v > 0x0fffffff) v -= 0x20000000;
      return v | 0;
    }
    case 5: return readDouble();
    case 6: return readStr();
    case 7: { // xml doc
      const u = u29();
      if ((u & 1) === 0) return strRef[u >> 1];
      const len = u >> 1;
      const s = buf.toString('utf8', pos, pos + len);
      pos += len;
      strRef.push(s);
      return s;
    }
    case 8: { // date: double ms + U29 local flag
      const t = readDouble();
      u29();
      return new Date(t);
    }
    case 9: { // array
      const u = u29();
      if ((u & 1) === 0) return objRef[u >> 1];
      const denseLen = u >> 1;
      const arr = [];
      objRef.push(arr);
      // associative
      for (;;) {
        const key = readStr();
        if (key === '') break;
        arr[key] = readObject();
      }
      for (let i = 0; i < denseLen; i++) arr[i] = readObject();
      return arr;
    }
    case 10: { // object
      const u = u29();
      if ((u & 1) === 0) return objRef[u >> 1];
      let traits;
      if ((u & 2) === 0) {
        // inline traits: U29T
        const t = u29();
        if ((t & 1) === 0) {
          traits = traitsRef[t >> 1];
        } else {
          const externalizable = (t & 4) !== 0;
          const dynamic = (t & 8) !== 0;
          const count = t >> 4;
          const members = [];
          for (let i = 0; i < count; i++) members.push(readStr());
          traits = { externalizable, dynamic, members };
          traitsRef.push(traits);
        }
      } else {
        traits = traitsRef[u >> 1];
      }
      const obj = {};
      if (traits.classAlias) obj[AMF_CLASS] = traits.classAlias;
      objRef.push(obj);
      for (const m of traits.members) obj[m] = readObject();
      if (traits.dynamic) {
        for (;;) {
          const key = readStr();
          if (key === '') break;
          obj[key] = readObject();
        }
      }
      if (traits.externalizable) {
        // 不支持 — 记录
        throw new Error('externalizable object not supported at ' + (pos - 1));
      }
      return obj;
    }
    case 12: { // bytearray
      const u = u29();
      if ((u & 1) === 0) return objRef[u >> 1];
      const len = u >> 1;
      const b = buf.subarray(pos, pos + len);
      pos += len;
      objRef.push(b);
      return b;
    }
    default:
      throw new Error('unsupported marker ' + marker + ' at ' + (pos - 1));
  }
}

const AMF_CLASS = '$class';
// 修正：traits 上可能有 className —— AMF3 typed object: traits 的第一个字符串是类名！
// 重新实现 object 分支（typed object：traits 后第一个 member 前有 className 字符串）

// 实际上 AMF3 规范：traits-info 后若是 typed object，先读 className 字符串。
// 上面的实现遗漏了 —— 修正版：
function readObject2() {
  const marker = buf[pos++];
  if (marker === 10) {
    const u = u29();
    if ((u & 1) === 0) return objRef[u >> 1];
    let traits;
    if ((u & 2) === 0) {
      // traits 引用
      traits = traitsRef[u >> 2];
      if (!traits) throw new Error('bad traits ref ' + (u >> 2) + ' at ' + (pos - 1));
    } else {
      const externalizable = (u & 4) !== 0;
      const dynamic = (u & 8) !== 0;
      const count = u >> 4;
      const className = readStr(); // typed object class name
      const members = [];
      for (let i = 0; i < count; i++) members.push(readStr());
      traits = { externalizable, dynamic, members, className };
      traitsRef.push(traits);
    }
    const obj = {};
    if (traits.className && traits.className !== '') obj[AMF_CLASS] = traits.className;
    objRef.push(obj);
    const dbg = process.env.DBG_TCI && traits.className && traits.className.endsWith('TaskConfigInfo');
    for (const m of traits.members) {
      const before = pos;
      obj[m] = readObject2();
      if (dbg) {
        const v = obj[m];
        let s = typeof v === 'object' ? (v && v[AMF_CLASS] ? v[AMF_CLASS] : JSON.stringify(v)) : String(v);
        console.log(`  [${m}] marker=${buf[before].toString(16)} @${before} => ${String(s).slice(0, 60)}`);
      }
    }
    if (dbg) process.env.DBG_TCI = '';
    if (traits.dynamic) {
      for (;;) {
        const key = readStr();
        if (key === '') break;
        obj[key] = readObject2();
      }
    }
    return obj;
  }
  // 其余 marker 复用 readObject（递归用 readObject2）
  pos--; // readObject 会再读 marker
  // 手动展开：对非 object marker 调用原实现但其内部递归需用 readObject2 —— 简化：内联处理常用 marker
  const m2 = buf[pos++];
  switch (m2) {
    case 0: return undefined;
    case 1: return null;
    case 2: return false;
    case 3: return true;
    case 4: {
      let v = u29();
      if (v > 0x0fffffff) v -= 0x20000000;
      return v | 0;
    }
    case 5: return readDouble();
    case 6: return readStr();
    case 8: { const t = readDouble(); u29(); return new Date(t); }
    case 9: {
      const u = u29();
      if ((u & 1) === 0) return objRef[u >> 1];
      const denseLen = u >> 1;
      const arr = [];
      objRef.push(arr);
      for (;;) {
        const key = readStr();
        if (key === '') break;
        arr[key] = readObject2();
      }
      for (let i = 0; i < denseLen; i++) arr[i] = readObject2();
      return arr;
    }
    case 12: {
      const u = u29();
      if ((u & 1) === 0) return objRef[u >> 1];
      const len = u >> 1;
      const b = buf.subarray(pos, pos + len);
      pos += len;
      objRef.push(b);
      return b;
    }
    default:
      throw new Error('unsupported marker ' + m2 + ' at ' + (pos - 1));
  }
}

let root;
try {
  root = readObject2();
} catch (e) {
  console.log('PARSE STOPPED:', e.message);
  // 动态对象已读部分在 objRef 中 —— 找根对象
  const dyn = objRef.find(o => o && typeof o === 'object' && ('task' in o || 'link' in o || 'tree' in o));
  if (dyn) root = dyn;
  else { console.log('no partial root'); process.exit(1); }
}
const want = process.argv.slice(3).map(Number);
console.log('root keys:', Object.keys(root).map(k => `${k}(${(root[k] || []).length ?? '?'})`).join(', '));
const tasks = root.task || [];
if (want.length) {
  for (const id of want) {
    const t = tasks.find(x => x && x.id === id);
    if (!t) { console.log(`task ${id}: NOT FOUND`); continue; }
    console.log(`\n=== task ${id} ===`);
    for (const [k, v] of Object.entries(t)) {
      if (k === AMF_CLASS) continue;
      let s;
      if (v && typeof v === 'object' && v[AMF_CLASS]) {
        s = v[AMF_CLASS] + ' ' + JSON.stringify(v, (kk, vv) => (kk === AMF_CLASS ? undefined : vv));
      } else {
        s = JSON.stringify(v);
      }
      if (s && s.length > 300) s = s.slice(0, 300) + '...';
      console.log(`  ${k} = ${s}`);
    }
  }
} else {
  // 列出前 10 个
  for (const t of tasks.slice(0, 10)) console.log(t.id, t.name, 'type=' + t.type);
}

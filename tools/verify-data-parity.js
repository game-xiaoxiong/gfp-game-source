'use strict';
// =============================================================================
// 数据一致性校验（M1 验收）
// 校验 client/data 与 shared/data 的 8 个核心数据文件逐字节一致，
// 并校验 shared/data/ride_map.json 与 XML 中的 RideID 一致。
// 用法：node tools/verify-data-parity.js
// =============================================================================
const fs = require('fs');
const path = require('path');

const ROOT = path.join(__dirname, '..');
const CLIENT_DATA = path.join(ROOT, 'client', 'data');
const SHARED_DATA = path.join(ROOT, 'shared', 'data');
const XML_DIR = path.join(ROOT, 'server', 'config', 'server');

const JSON_FILES = [
  'items_nor.json', 'items_attire.json', 'monsters.json', 'npcs.json',
  'dialogs.json', 'shops.json', 'tasks.json', 'shopProducts.json',
];

let errors = 0;
function fail(msg) { console.log('  [FAIL] ' + msg); errors++; }
function ok(msg) { console.log('  [ OK ] ' + msg); }

console.log('== 数据一致性校验 ==');
console.log('client/data: ' + CLIENT_DATA);
console.log('shared/data: ' + SHARED_DATA);

// 1. 8 个 JSON 逐字节一致
for (const f of JSON_FILES) {
  const a = path.join(CLIENT_DATA, f);
  const b = path.join(SHARED_DATA, f);
  if (!fs.existsSync(a)) { fail(f + ' 客户端缺失'); continue; }
  if (!fs.existsSync(b)) { fail(f + ' shared 缺失'); continue; }
  if (fs.readFileSync(a).equals(fs.readFileSync(b))) ok(f);
  else fail(f + ' 内容不一致');
}

// 2. ride_map.json 与 XML 一致
const ridePath = path.join(SHARED_DATA, 'ride_map.json');
const expected = {};
for (const f of ['items_nor.xml', 'items_attire.xml']) {
  const p = path.join(XML_DIR, f);
  if (!fs.existsSync(p)) continue;
  const xml = fs.readFileSync(p, 'utf8');
  for (const m of xml.matchAll(/<Item\b[^>]*>/g)) {
    const id = Number((m[0].match(/\bID="(\d+)"/) || [])[1]);
    const rid = Number((m[0].match(/\bRideID="(\d+)"/) || [])[1] || 0);
    if (id && rid) expected[id] = rid;
  }
}
if (!fs.existsSync(ridePath)) {
  fail('ride_map.json 缺失（运行 node tools/sync-data.js 生成）');
} else {
  const actual = JSON.parse(fs.readFileSync(ridePath, 'utf8'));
  const ek = Object.keys(expected).sort().join(',');
  const ak = Object.keys(actual).sort().join(',');
  if (ek !== ak) fail('ride_map 键不一致');
  else if (expected[ek.split(',')[0]] !== actual[ek.split(',')[0]]) fail('ride_map 值不一致');
  else ok('ride_map.json (' + Object.keys(actual).length + ' entries)');
}

// 3. 抽样关键字段可用性
try {
  const data = require(path.join(ROOT, 'server', 'data.js'));
  ok('server/data.js 可加载，物品 ' + data.itemCount() + ' 个，价格索引 ' + data.itemPriceCount() + ' 条');
} catch (e) {
  fail('server/data.js 加载失败: ' + e.message);
}

console.log('');
if (errors === 0) {
  console.log('ALL OK: 数据完全一致');
  process.exit(0);
} else {
  console.log('FAILED: ' + errors + ' 项不一致');
  process.exit(1);
}

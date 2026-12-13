'use strict';
// =============================================================================
// 数据同步工具（M1）
// 职责：
//   1. client/data/*.json  ->  shared/data/*.json   （单一真理源，客户端为主）
//   2. server/config/server/*.xml 中仅客户端 JSON 缺失的字段（RideID）
//      -> shared/data/ride_map.json
// 用法：node tools/sync-data.js [--check]
//   --check 只校验差异，不写文件
// =============================================================================
const fs = require('fs');
const path = require('path');

const ROOT = path.join(__dirname, '..');
const CLIENT_DATA = path.join(ROOT, 'client', 'data');
const SHARED_DATA = path.join(ROOT, 'shared', 'data');
const XML_DIR = path.join(ROOT, 'server', 'config', 'server');

const JSON_FILES = [
  'items_nor.json',
  'items_attire.json',
  'monsters.json',
  'npcs.json',
  'dialogs.json',
  'shops.json',
  'tasks.json',
  'shopProducts.json',
];

const CHECK = process.argv.includes('--check');

function ensureDir(d) {
  if (!fs.existsSync(d)) fs.mkdirSync(d, { recursive: true });
}

function syncJson() {
  ensureDir(SHARED_DATA);
  const diffs = [];
  for (const f of JSON_FILES) {
    const src = path.join(CLIENT_DATA, f);
    const dst = path.join(SHARED_DATA, f);
    if (!fs.existsSync(src)) { diffs.push(f + ' (client missing)'); continue; }
    const srcBuf = fs.readFileSync(src);
    const same = fs.existsSync(dst) && fs.readFileSync(dst).equals(srcBuf);
    if (!same) {
      diffs.push(f);
      if (!CHECK) fs.writeFileSync(dst, srcBuf);
    }
  }
  return diffs;
}

// 从 XML 提取 RideID（客户端 JSON 未包含此字段）
function extractRideMap() {
  const map = {};
  for (const f of ['items_nor.xml', 'items_attire.xml']) {
    const p = path.join(XML_DIR, f);
    if (!fs.existsSync(p)) continue;
    const xml = fs.readFileSync(p, 'utf8');
    for (const m of xml.matchAll(/<Item\b[^>]*>/g)) {
      const tag = m[0];
      const id = Number((tag.match(/\bID="(\d+)"/) || [])[1]);
      const rideID = Number((tag.match(/\bRideID="(\d+)"/) || [])[1] || 0);
      if (id && rideID) map[id] = rideID;
    }
  }
  return map;
}

function syncRideMap() {
  const map = extractRideMap();
  const dst = path.join(SHARED_DATA, 'ride_map.json');
  const body = JSON.stringify(map, null, 1);
  const same = fs.existsSync(dst) && fs.readFileSync(dst, 'utf8') === body;
  if (!same) {
    if (!CHECK) { ensureDir(SHARED_DATA); fs.writeFileSync(dst, body, 'utf8'); }
    return Object.keys(map).length + ' ride entries';
  }
  return null;
}

function main() {
  const diffs = syncJson();
  const ride = syncRideMap();
  if (CHECK) {
    if (diffs.length === 0 && !ride) {
      console.log('[sync-data] OK: shared/data 与 client/data 完全一致');
    } else {
      console.log('[sync-data] DIFF: ' + (diffs.length ? diffs.join(', ') : '') + (ride ? ' | ride_map: ' + ride : ''));
      process.exitCode = 1;
    }
  } else {
    console.log('[sync-data] synced ' + JSON_FILES.length + ' json files -> shared/data');
    if (diffs.length) console.log('  updated: ' + diffs.join(', '));
    console.log('  ride_map: ' + Object.keys(extractRideMap()).length + ' entries');
  }
}

main();

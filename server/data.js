'use strict';
// =============================================================================
// 统一数据加载器（M1 数据统一）
// 单一真理源：shared/data/*.json（与 client/data 同源）
// 服务端所有模块通过本文件读取物品/装备/怪物/NPC/任务等数据，不再解析 XML。
// =============================================================================
const fs = require('fs');
const path = require('path');

const DATA_DIR = path.join(__dirname, '..', 'shared', 'data');

function loadJson(name, fallback) {
  try {
    return JSON.parse(fs.readFileSync(path.join(DATA_DIR, name), 'utf8'));
  } catch (e) {
    return fallback;
  }
}

const itemsNor = loadJson('items_nor.json', {});
const itemsAttire = loadJson('items_attire.json', {});
const monsters = loadJson('monsters.json', {});
const npcs = loadJson('npcs.json', {});
const dialogs = loadJson('dialogs.json', {});
const shops = loadJson('shops.json', {});
const tasks = loadJson('tasks.json', {});
const shopProducts = loadJson('shopProducts.json', {});
const rideMap = loadJson('ride_map.json', {});

// ---- 建立索引 ----
const ITEM_PRICES = new Map();
const ITEM_EQUIP_PARTS = new Map();
const ITEM_RIDE_IDS = new Map();

for (const [k, v] of Object.entries(itemsNor)) {
  const id = Number((v && v.id) || k);
  if (id) ITEM_PRICES.set(id, Number(v && v.price) || 0);
}
for (const [k, v] of Object.entries(itemsAttire)) {
  const id = Number((v && v.id) || k);
  if (!id) continue;
  if (v && v.price !== undefined) ITEM_PRICES.set(id, Number(v.price) || 0);
  if (v && v.equipPart) ITEM_EQUIP_PARTS.set(id, Number(v.equipPart));
}
for (const [k, v] of Object.entries(rideMap)) {
  const id = Number(k);
  if (id && v) ITEM_RIDE_IDS.set(id, Number(v));
}

// ---- 查询接口 ----
function getItem(id) { return itemsNor[id] || itemsAttire[id] || null; }
function getItemName(id) {
  const it = getItem(id);
  return it ? (it.name || ('物品' + id)) : ('物品' + id);
}
function getItemPrice(id) { return ITEM_PRICES.get(id) || 0; }
function getItemEquipPart(id) { return ITEM_EQUIP_PARTS.get(id) || 0; }
function getItemRideId(id) { return ITEM_RIDE_IDS.get(id) || 0; }
function getMonster(id) { return monsters[id] || null; }
function getNpc(id) { return npcs[id] || null; }
function getDialog(id) { return dialogs[id] || null; }
function getShop(id) { return shops[id] || null; }
function getTask(id) { return tasks[id] || null; }

module.exports = {
  DATA_DIR,
  // 原始数据
  itemsNor,
  itemsAttire,
  monsters,
  npcs,
  dialogs,
  shops,
  tasks,
  shopProducts,
  // 索引 Map（保持与旧 gameproto 接口一致）
  ITEM_PRICES,
  ITEM_EQUIP_PARTS,
  ITEM_RIDE_IDS,
  // 查询接口
  getItem,
  getItemName,
  getItemPrice,
  getItemEquipPart,
  getItemRideId,
  getMonster,
  getNpc,
  getDialog,
  getShop,
  getTask,
  itemPriceCount: () => ITEM_PRICES.size,
  itemCount: () => Object.keys(itemsNor).length + Object.keys(itemsAttire).length,
};

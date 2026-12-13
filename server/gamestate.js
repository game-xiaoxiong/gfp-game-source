'use strict';
// =============================================================================
// 游戏状态（M2）
// 严格镜像客户端 GameState.as 的字段与操作：
//   money/exp/level/hp/maxHp/atk/def/name/roleId
//   inventory{id:cnt} equips{part:itemId} taskProgress/tasksAccepted/tasksDone
//   addItem/removeItem/itemCount/equip/unequip/usePotion
// 持久化到 shared/state/gs_<uid>.json（与客户端 SharedObject 结构同构）
// =============================================================================
const fs = require('fs');
const path = require('path');
const statcalc = require('./statcalc');

const STATE_DIR = path.join(__dirname, '..', 'shared', 'state');

// 英雄默认名（对齐 GameConfig.HEROES）
const HERO_NAMES = { 1: '灵猴', 2: '兔娘', 3: '熊猫侠', 4: '龙太子', 5: '虎少侠', 6: '九尾狐' };
function heroName(roleId) { return HERO_NAMES[roleId] || HERO_NAMES[1]; }

function ensureDir() { if (!fs.existsSync(STATE_DIR)) fs.mkdirSync(STATE_DIR, { recursive: true }); }
function fileFor(uid) { return path.join(STATE_DIR, 'gs_' + (uid || 10001) + '.json'); }

// 新建角色（对齐 GameState 构造 + 默认值）
function newState(roleId, name) {
  const s = {
    money: 200,
    exp: 0,
    level: 1,
    hp: 400,
    maxHp: 400,
    atk: 30,
    def: 5,
    name: '',
    roleId: roleId || 1,
    inventory: {},
    equips: {},
    taskProgress: {},
    tasksAccepted: {},
    tasksDone: {},
    mapId: '1',
    px: 1500,
    py: 620,
  };
  statcalc.recomputeStats(s);
  s.hp = s.maxHp;
  s.name = name || heroName(s.roleId);
  return s;
}

// 对齐 GameState.fromObj
function fromObj(o) {
  const s = newState();
  if (!o) return s;
  if (o.money !== undefined) s.money = o.money;
  if (o.exp !== undefined) s.exp = o.exp;
  if (o.level !== undefined) s.level = o.level;
  if (o.name !== undefined) s.name = o.name;
  s.roleId = o.roleId !== undefined ? o.roleId : (o.role || s.roleId);
  s.inventory = o.inventory || {};
  s.equips = o.equips || {};
  s.taskProgress = o.taskProgress || {};
  s.tasksAccepted = o.tasksAccepted || {};
  s.tasksDone = o.tasksDone || {};
  s.mapId = o.mapId || '1';
  s.px = o.px !== undefined ? o.px : 1500;
  s.py = o.py !== undefined ? o.py : 620;
  statcalc.recomputeStats(s);
  if (o.hp !== undefined) s.hp = Math.min(o.hp, s.maxHp);
  else s.hp = s.maxHp;
  return s;
}

// 对齐 GameState.toObj
function toObj(s) {
  return {
    money: s.money, exp: s.exp, level: s.level, hp: s.hp, maxHp: s.maxHp,
    atk: s.atk, def: s.def, name: s.name, roleId: s.roleId,
    inventory: s.inventory, equips: s.equips,
    taskProgress: s.taskProgress, tasksAccepted: s.tasksAccepted, tasksDone: s.tasksDone,
    mapId: s.mapId, px: s.px, py: s.py,
  };
}

// ---- 物品 ----
function addItem(s, id, cnt) { s.inventory[id] = (s.inventory[id] || 0) + cnt; }
function removeItem(s, id, cnt) {
  const have = s.inventory[id] || 0;
  if (have < cnt) return false;
  s.inventory[id] = have - cnt;
  return true;
}
function itemCount(s, id) { return s.inventory[id] || 0; }

// ---- 装备 ----
function equip(s, itemId) {
  const it = require('./data').itemsAttire[itemId];
  if (!it) return false;
  if (itemCount(s, itemId) < 1) return false;
  const part = it.equipPart;
  if (part <= 0) return false;
  removeItem(s, itemId, 1);
  s.equips[part] = itemId;
  statcalc.recomputeStats(s);
  return true;
}
function unequip(s, part) {
  if (s.equips[part] !== undefined) {
    addItem(s, s.equips[part], 1);
    delete s.equips[part];
    statcalc.recomputeStats(s);
  }
}

// ---- 药品 ----
function usePotion(s, itemId) {
  const it = require('./data').itemsNor[itemId];
  if (!it || itemCount(s, itemId) < 1) return false;
  const healAmt = itemId === 1303001 ? 200 : (itemId === 1303002 ? 400 : 150);
  if (s.hp >= s.maxHp) return false;
  removeItem(s, itemId, 1);
  s.hp = Math.min(s.maxHp, s.hp + healAmt);
  return true;
}

// ---- 持久化 ----
function load(uid) {
  try {
    const o = JSON.parse(fs.readFileSync(fileFor(uid), 'utf8'));
    return fromObj(o);
  } catch (e) {
    return newState();
  }
}
function save(uid, s) {
  try {
    ensureDir();
    fs.writeFileSync(fileFor(uid), JSON.stringify(toObj(s), null, 1), 'utf8');
    return true;
  } catch (e) {
    return false;
  }
}

module.exports = {
  STATE_DIR,
  HERO_NAMES,
  heroName,
  newState,
  fromObj,
  toObj,
  addItem,
  removeItem,
  itemCount,
  equip,
  unequip,
  usePotion,
  load,
  save,
};

'use strict';
// =============================================================================
// 《功夫派》游戏服协议实现（里程碑3+）
// 帧仍为 18 字节头 + 体；游戏服连接的“体”需用 MessageEncrypt 加解密。
// 加密 key 来自 unpacked/ClientCoreDLL/binaryData/2.bin：
//   'taomee_konfu_rock77#!%&~\0'（25B），周期 26，第 26 个（下标 25）取 key[0]
// =============================================================================

const GAME_KEY = Buffer.from('taomee_konfu_rock77#!%&~\0', 'latin1');
const fs = require('fs');
const path = require('path');
const INVENTORY_PATH = path.join(__dirname, 'inventory.json');
const DAILY_ACTIVITY_PATH = path.join(__dirname, 'daily_activity_map.json');
const DAILY_STATE_PATH = path.join(__dirname, 'daily_state.json');
const DAILY_ACTIVITY_MAP = (() => { try { return require('./daily_activity_map.json'); } catch (e) { return {}; } })();
const SUMMON_DATA = (() => { try { return require('./summon_config_map.json'); } catch (e) { return {}; } })();
const SUMMON_CONFIG = SUMMON_DATA.summons || {};
const SUMMON_HATCHES = SUMMON_DATA.hatches || {};

// 明文 -> 密文（客户端 decrypt 的逆过程）；密文比明文长 1 字节
function gameEncrypt(P) {
  const L = P.length;
  const B1 = Buffer.alloc(L);
  for (let j = 0; j < L; j++) {
    const r = j % 26;
    B1[j] = P[j] ^ (r < 25 ? GAME_KEY[r] : GAME_KEY[0]);
  }
  const E = Buffer.alloc(L + 1);
  for (let k = 0; k <= L; k++) {
    const top = k < L ? (B1[k] & 7) << 5 : 0;
    const low = k >= 1 ? (B1[k - 1] >> 3) & 0x1f : 0;
    E[k] = top | low;
  }
  return E;
}

// 密文 -> 明文（对应客户端 MDecrypt）
function gameDecrypt(E) {
  const N = E.length;
  if (N < 1) return Buffer.alloc(0);
  const L = N - 1;
  const B = Buffer.alloc(L);
  for (let i = 0; i < L; i++) {
    B[i] = (((E[i + 1] << 3) & 0xff) | ((E[i] & 0xe0) >>> 5)) & 0xff;
  }
  const P = Buffer.alloc(L);
  for (let j = 0; j < L; j++) {
    const r = j % 26;
    P[j] = B[j] ^ (r < 25 ? GAME_KEY[r] : GAME_KEY[0]);
  }
  return P;
}

// ---- 写入器 ----
function writer() {
  const parts = [];
  const w = {
    u8(v) { const b = Buffer.alloc(1); b.writeUInt8(v & 0xff, 0); parts.push(b); return w; },
    u16(v) { const b = Buffer.alloc(2); b.writeUInt16BE(v & 0xffff, 0); parts.push(b); return w; },
    u32(v) { const b = Buffer.alloc(4); b.writeUInt32BE(v >>> 0, 0); parts.push(b); return w; },
    u64(v) { const b = Buffer.alloc(8); b.writeUInt32BE(Math.floor(v / 4294967296) >>> 0, 0); b.writeUInt32BE(v >>> 0, 4); parts.push(b); return w; },
    fixed(s, n) { const b = Buffer.alloc(n); Buffer.from(String(s), 'utf8').copy(b, 0, 0, n); parts.push(b); return w; },
    raw(buf) { parts.push(Buffer.from(buf)); return w; },
    out() { return Buffer.concat(parts); },
  };
  return w;
}

// ---- 读取器（解密后的明文） ----
function reader(buf) {
  const r = {
    pos: 0,
    u8() { const v = buf.readUInt8(r.pos); r.pos += 1; return v; },
    u16() { const v = buf.readUInt16BE(r.pos); r.pos += 2; return v; },
    u32() { const v = buf.readUInt32BE(r.pos); r.pos += 4; return v; },
    utf(n) { const s = buf.toString('utf8', r.pos, r.pos + n).replace(/\0+$/, ''); r.pos += n; return s; },
    left() { return buf.length - r.pos; },
  };
  return r;
}

const NICK = '小侠士';
const MAP_ID = 1;         // 一气学院
// 角色等级/经验（与 stub.js taskState.lv 同步）。经验表 = 客户端 AttributeConfig.EXP_TM_ARR
// （累计经验：下标 lv-1 = 升到 lv 级所需的总经验）。客户端升级经验显示 = exp - EXP_TM_ARR[lv-1]。
const EXP_TM_ARR = [0, 2000, 4310, 6990, 10110, 13750, 18000, 22960, 28740, 35460, 43250, 52250, 62610, 74490, 88060, 103500, 121000, 140760, 162990, 187910, 216120, 248240, 284910, 326790, 374560, 428920, 490590, 560310, 638840, 726960, 825470, 935190, 1056960, 1191640, 1340110, 1503270, 1682040, 1877360, 2090190, 2321510, 2572320, 2843640, 3136510, 3451990, 3791160, 4155120, 4544990, 4961910, 5407040, 5881560, 6386670, 6923590, 7493560, 8097840, 8737710, 9414470, 10129440, 10883960, 11679390, 12517110, 13398520, 14325040, 15298110, 16319190, 17389760, 18512020, 19688270, 20920910, 22212440, 23565460, 24982670, 26466870, 28020960, 29647940, 31350910, 33133070, 34997720, 36948260, 38988190, 41121110, 43359020, 45714220, 48199310, 50827190, 53611060, 56564420, 59701070, 63035110, 66580940, 70353260, 74367070, 78637670, 83180660, 88011940, 93147710, 98604470, 104399020, 110548460, 117070190, 123981910, 131314620, 139130320, 147522010, 156613690, 166560360, 177548020, 189793670, 203545310, 219081940, 236713560, 256781170, 279656770, 305743360, 335474940, 369316510, 407764070, 451344620, 500616160, 556167690, 618619210, 688621720, 766857220, 854038710, 950910190, 1058246660, 1176854120, 1307569570, 1451261010, 1608827440, 1781198860];
const MAX_ROLE_LV = 120;
let ROLE_LV = 5;           // 里程碑5：章节1任务 roleLevel=5，需 Lv≥5 才可接取（与 stub.js taskState.lv 一致）
let ROLE_EXP = null;       // null = 尚未下发过；按当前等级取累计经验下限，避免“升级经验”显示负数
const GROWTH_PATH = path.join(__dirname, 'growth.json');
try {
  const g = JSON.parse(fs.readFileSync(GROWTH_PATH, 'utf8'));
  if (g && Number.isInteger(g.lv) && g.lv >= 1) { ROLE_LV = g.lv; ROLE_EXP = Number.isFinite(g.exp) ? g.exp : null; }
} catch (e) {}
function saveGrowth() {
  try { fs.writeFileSync(GROWTH_PATH, JSON.stringify({ lv: ROLE_LV, exp: ROLE_EXP }), 'utf8'); } catch (e) {}
}
// 升到 lv 级所需的累计经验
function expTotalForLevel(lv) {
  const i = Math.max(1, Math.min(MAX_ROLE_LV, lv)) - 1;
  return EXP_TM_ARR[Math.min(i, EXP_TM_ARR.length - 1)];
}
// 保证 exp >= 当前等级累计经验（否则客户端 TootalExpBar.refreshExpBar 会算出负数）
function normalizeExp() {
  const floor = expTotalForLevel(ROLE_LV);
  if (!Number.isFinite(ROLE_EXP) || ROLE_EXP < floor) ROLE_EXP = floor;
}
// 由累计经验反推等级
function levelForExp(exp) {
  let lv = 1;
  for (let i = 0; i < EXP_TM_ARR.length && i < MAX_ROLE_LV; i++) if (exp >= EXP_TM_ARR[i]) lv = i + 1;
  return lv;
}
// OFFLINE-PATCH(真人实测-升级节奏)：任务配置里的 exp 是按“任务等级”设计的（如 523 给 234000），
// 但实测角色从 Lv5 起步，直接吃满会一步跳到 Lv21，导致后续主线任务等级错位、无法继续。
// 单次经验发放最多升 MAX_LEVEL_STEP 级；超出部分丢弃，并把经验精确截断到目标等级的累计上限，
// 这样 TootalExpBar 显示 100% 且不会因经验溢出继续跳级。
const MAX_LEVEL_STEP = 2;
function addRoleExp(delta) {
  normalizeExp();
  const beforeLv = ROLE_LV;
  ROLE_EXP += Math.max(0, Number(delta) || 0);
  let newLv = levelForExp(ROLE_EXP);
  if (newLv > beforeLv + MAX_LEVEL_STEP) {
    newLv = beforeLv + MAX_LEVEL_STEP;
    ROLE_EXP = expTotalForLevel(newLv); // 截断到目标等级累计经验，避免经验溢出再次跳级
  }
  const leveled = newLv > beforeLv;
  ROLE_LV = newLv;
  saveGrowth();
  return { lv: ROLE_LV, exp: ROLE_EXP, leveled };
}
function setRoleGrowth(lv, exp) {
  if (Number.isInteger(lv) && lv >= 1) ROLE_LV = Math.min(MAX_ROLE_LV, lv);
  if (Number.isFinite(exp)) ROLE_EXP = exp;
  normalizeExp();
  saveGrowth();
}
function getRoleGrowth() {
  normalizeExp();
  return { lv: ROLE_LV, exp: ROLE_EXP };
}

function currentRoleType() {
  try {
    const role = JSON.parse(fs.readFileSync(path.join(__dirname, 'role.json'), 'utf8'));
    if (Number.isInteger(role.roleType) && role.roleType >= 1 && role.roleType <= 8) return role.roleType;
  } catch (e) {}
  return 1;
}
function currentRoleNick() {
  try {
    const role = JSON.parse(fs.readFileSync(path.join(__dirname, 'role.json'), 'utf8'));
    if (typeof role.nick === 'string' && role.nick) return role.nick;
  } catch (e) {}
  return NICK;
}
function currentRoleCreateTime() {
  try {
    const role = JSON.parse(fs.readFileSync(path.join(__dirname, 'role.json'), 'utf8'));
    if (Number.isInteger(role.createTime)) return role.createTime;
  } catch (e) {}
  return 1000;
}

// ---------------------------------------------------------------------------
// 2001 MAP_ENTER：UserInfo.updateActorInfo
// ---------------------------------------------------------------------------
function enterMapResp(userID, req) {
  // 请求体：[u32 0][u32 mapID][u32 x][u32 y][u32 teleport]
  let x = 300, y = 300;
  try {
    const r = reader(req);
    r.u32();
    const mapID = r.u32();
    const rx = r.u32(), ry = r.u32();
    if (rx && ry) { x = rx; y = ry; }
    if (mapID) void mapID;
  } catch (e) { /* 保守回退 */ }

  const w = writer();
  w.u32(userID);        // 未使用
  w.u32(1000);          // createTime
  w.u32(currentRoleType()); // roleType（和持久化角色创建选择一致）
  w.u32(1);             // quality
  w.u32(0);             // turnBack
  w.u32(0);             // overHeadState
  w.u32(0);             // vip_type
  w.u32(0);             // vip
  w.u32(0);             // titleID
  w.u32(1);             // isCanChangeCloth
  w.u32(getRideID());   // ridedID
  w.fixed(NICK, 16);    // nick
  w.u32(ROLE_LV);       // lv（里程碑5：进图 updateActorInfo 会覆盖 lv，必须与 1001 一致）
  w.u32(0);             // expHigh
  w.u32(0);             // expLow
  w.u32(0);             // 未使用
  w.u32(0);             // honor
  w.u32(x).u32(y);      // pos
  w.u32(0);             // zhengGuTM
  w.u32(0);             // zhengGuType
  w.u32(0);             // fightTeamId
  w.u32(0);             // fightTeamJobIndex
  w.fixed('', 16);      // fightTeamName
  w.fixed('', 16);      // fightTeamJobName
  w.u32(0);             // monsterID
  return w.out();
}

// ---------------------------------------------------------------------------
// 通用小响应
// ---------------------------------------------------------------------------
function u32s(...vals) {
  const w = writer();
  vals.forEach((v) => w.u32(v));
  return w.out();
}

const SKILLS = [100801, 100802, 100803, 100804, 100805, 100806]; // 伊尔/猴系基础技能
const EQUIPS = [100031, 100032, 100033, 100034, 100035, 100036, 100037]; // 角色 1（伊尔）新手装备套

// OFFLINE-PATCH(里程碑6 商城)：购买道具记录（{id,count}），2605 BAG_GETITEM 合并返回，
// 解决 onGetItems 用服务器列表整体替换 _itemList 导致购买道具丢失的问题
const DEFAULT_ITEMS = [100074, 100075, 100076, 100077, 100078, 100079, 100080].map(id => ({ id, count: 1 }));
let savedInventory = { items: DEFAULT_ITEMS, equips: [], removedEquips: [], equipped: [], coins: 999999999, rideID: 0 };
try {
  const v = JSON.parse(fs.readFileSync(INVENTORY_PATH, 'utf8'));
  if (v && Array.isArray(v.items) && Array.isArray(v.equips)) {
    savedInventory = {
      items: v.items,
      equips: v.equips,
      removedEquips: Array.isArray(v.removedEquips) ? v.removedEquips : [],
      equipped: Array.isArray(v.equipped) ? v.equipped : [],
      coins: Number.isFinite(v.coins) ? v.coins : 999999999,
      rideID: Number.isInteger(v.rideID) ? v.rideID : 0,
    };
  }
} catch (e) {}
const PURCHASED = savedInventory.items; // {id, count}
// OFFLINE-PATCH(里程碑6 商城)：商城(Mall)购买装备记录（2819 BUY_SHOPPING_CART → addEquip），
// 2606 BAG_GETEQUIP 合并返回（onGetEquips 整体替换 _equipList）
const PURCHASED_EQUIPS = savedInventory.equips; // {itemID, leftTime, duration, gotTime, endTime}
const REMOVED_BASE_EQUIPS = new Set(savedInventory.removedEquips);
const EQUIPPED = savedInventory.equipped;
// 商城商品 storeID→itemID 映射（从 ClientCoreDLL 内嵌 MallXmlInfo_xmlSales 提取，extract-mall.js）
const STORE_MAP = require('./store_item_map.json');
// 装备唯一 uid 递增（leftTime 作唯一标识）
let EQUIP_UID = PURCHASED_EQUIPS.reduce((max, e) => Math.max(max, Number(e.leftTime) || 0), 1000);
function saveInventory() {
  try { fs.writeFileSync(INVENTORY_PATH, JSON.stringify({ items: PURCHASED, equips: PURCHASED_EQUIPS, removedEquips: [...REMOVED_BASE_EQUIPS], equipped: EQUIPPED, coins: savedInventory.coins, rideID: savedInventory.rideID }, null, 1), 'utf8'); } catch (e) {}
}
function addPurchasedItem(itemID, count) {
  if (!itemID || !count) return;
  const pi = PURCHASED.findIndex((p) => p.id === itemID);
  if (pi >= 0) PURCHASED[pi].count += count;
  else PURCHASED.push({ id: itemID, count });
  saveInventory();
}
function addPurchasedEquip(itemID, now = Math.floor(Date.now() / 1000)) {
  if (!itemID) return null;
  const equip = { itemID, leftTime: ++EQUIP_UID, duration: 10000, gotTime: now, endTime: 0 };
  PURCHASED_EQUIPS.push(equip);
  saveInventory();
  return equip;
}
function removePurchasedItem(itemID, count = 1) {
  const pi = PURCHASED.findIndex((p) => p.id === itemID);
  if (pi < 0 || count <= 0) return false;
  const removed = Math.min(PURCHASED[pi].count, count);
  PURCHASED[pi].count -= removed;
  if (PURCHASED[pi].count <= 0) PURCHASED.splice(pi, 1);
  saveInventory();
  return removed;
}
function removePurchasedEquip(itemID, leftTime) {
  const idx = PURCHASED_EQUIPS.findIndex((e) => e.leftTime === leftTime && e.itemID === itemID);
  if (idx >= 0) { PURCHASED_EQUIPS.splice(idx, 1); saveInventory(); return true; }
  const base = EQUIPS[leftTime - 1];
  if (base === itemID && leftTime >= 1 && leftTime <= EQUIPS.length) {
    REMOVED_BASE_EQUIPS.add(leftTime);
    saveInventory();
    return true;
  }
  return false;
}
function getBaseEquipEntries() {
  return EQUIPS.map((itemID, i) => ({ itemID, leftTime: i + 1, duration: 10000, gotTime: 0, endTime: 0 }))
    .filter((e) => !REMOVED_BASE_EQUIPS.has(e.leftTime));
}
function findEquip(itemID, leftTime) {
  return PURCHASED_EQUIPS.find(e => e.itemID === itemID && e.leftTime === leftTime)
    || getBaseEquipEntries().find(e => e.itemID === itemID && e.leftTime === leftTime)
    || (ITEM_EQUIP_PARTS.has(itemID) ? { itemID, leftTime, duration: 10000, gotTime: 0, endTime: 0 } : null);
}
function writeClothEquip(w, e) {
  w.u32(e.itemID).u32(e.leftTime).u32(e.duration || 10000).u32(e.strengthenLV || 0);
  w.u32(0).u32(0).u32(0).u32(0).u32(0); // jewelrys
  w.u32(e.skillID || 0).u32(e.skillRate || 0);
  w.u32(e.legendValue1 || 0).u32(e.legendValue2 || 0).u32(e.legendValue3 || 0);
  w.u32(e.gildSkillID || 0).u32(e.classType || 0).u32(e.classValue || 0).u32(e.ronglianMode || 0).u32(e.tradeMode || 0);
  w.u32(0).u32(0).u32(0).u32(0).u32(0).u32(0); // reserved
  w.u32(e.enabledMagicWeaponID || 0);
}
function writeFashionEquip(w, e) {
  w.u32(e.itemID).u32(e.leftTime).u32(e.duration || 10000).u32(e.strengthenLV || 0);
  w.u32(e.skillID || 0).u32(e.skillRate || 0).u32(e.legendValue1 || 0).u32(e.legendValue2 || 0).u32(e.legendValue3 || 0);
}
function getCoinBalance() { return savedInventory.coins >>> 0; }
function setCoinBalance(value) { savedInventory.coins = Math.max(0, Math.min(0xffffffff, Math.trunc(value))); saveInventory(); }
function getRideID() { return savedInventory.rideID >>> 0; }

// M1 数据统一：物品价格/装备部位/坐骑ID 统一从 shared/data/*.json 读取（不再解析 XML）
// 数据源由 tools/sync-data.js 从 client/data 同步而来，客户端即真理源。
const { ITEM_PRICES, ITEM_RIDE_IDS, ITEM_EQUIP_PARTS } = require('./data');

const ITEM_DROPS = new Map();
let nextDropID = 900000;
function spawnItemDrop(itemID, count = 1, posX = 850, posY = 430) {
  const drop = { onlyID: ++nextDropID, itemID, count, posX, posY };
  ITEM_DROPS.set(drop.onlyID, drop);
  return drop;
}
function getRides() {
  return [...getBaseEquipEntries(), ...PURCHASED_EQUIPS].filter(e => ITEM_RIDE_IDS.has(e.itemID));
}
let dailyState = { claims: {} };
try {
  const v = JSON.parse(fs.readFileSync(DAILY_STATE_PATH, 'utf8'));
  if (v && v.claims && typeof v.claims === 'object') dailyState = v;
} catch (e) {}
function saveDailyState() {
  try { fs.writeFileSync(DAILY_STATE_PATH, JSON.stringify(dailyState, null, 1), 'utf8'); } catch (e) {}
}
function dailyBucket(restrictFlag, date = new Date()) {
  const yyyy = date.getUTCFullYear(), mm = String(date.getUTCMonth() + 1).padStart(2, '0'), dd = String(date.getUTCDate()).padStart(2, '0');
  if (restrictFlag === 4) return 'lifetime';
  if (restrictFlag === 1) {
    const monday = new Date(Date.UTC(yyyy, date.getUTCMonth(), date.getUTCDate() - ((date.getUTCDay() + 6) % 7)));
    return 'week:' + monday.toISOString().slice(0, 10);
  }
  if (restrictFlag === 2) return 'month:' + yyyy + '-' + mm;
  return 'day:' + yyyy + '-' + mm + '-' + dd;
}
function dailyCostAvailable(cost) {
  if (cost.giveType === 3 && cost.id === 1) return getCoinBalance() >= cost.count;
  if (cost.giveType === 2) return (PURCHASED.find(p => p.id === cost.id)?.count || 0) >= cost.count;
  return true;
}
function consumeDailyCost(cost) {
  if (cost.giveType === 3 && cost.id === 1) setCoinBalance(getCoinBalance() - cost.count);
  else if (cost.giveType === 2) removePurchasedItem(cost.id, cost.count);
}
function chooseDailyRewards(rewards, id, claimCount) {
  if (!rewards.length) return [];
  const weighted = rewards.filter(r => r.odds > 0);
  if (!weighted.length) return rewards;
  const total = weighted.reduce((sum, r) => sum + r.odds, 0);
  let pick = ((id * 1103515245 + (claimCount + 1) * 12345) >>> 0) % total;
  for (const r of weighted) { pick -= r.odds; if (pick < 0) return [r]; }
  return [weighted[weighted.length - 1]];
}
function buildDailyActivityAward(id) {
  const info = DAILY_ACTIVITY_MAP[id];
  const w = writer();
  if (!info) return w.u32(0).u32(id).u32(0).u32(0).out();
  const key = String(id);
  const bucket = dailyBucket(info.restrictFlag);
  let claim = dailyState.claims[key];
  if (!claim || claim.bucket !== bucket) claim = { bucket, count: 0 };
  const claimCount = claim.count;
  const atLimit = info.topLimit > 0 && claimCount >= info.topLimit;
  const enough = info.costs.every(dailyCostAvailable);
  if (atLimit || !enough) return w.u32(0).u32(id).u32(0).u32(0).out();

  for (const cost of info.costs) consumeDailyCost(cost);
  const rewards = chooseDailyRewards(info.rewards || [], id, claimCount)
    .filter(r => !r.roleType || r.roleType === currentRoleType());
  const items = rewards.filter(r => r.giveType !== 1);
  const equips = rewards.filter(r => r.giveType === 1);
  const now = Math.floor(Date.now() / 1000);
  for (const r of items) {
    if (r.id === 1) setCoinBalance(getCoinBalance() + r.count);
    else if (r.id > 1 && r.count > 0) addPurchasedItem(r.id, r.count);
  }
  const equipInstances = equips.map(r => ({ reward: r, equip: addPurchasedEquip(r.id, now) }));
  claim.count++;
  dailyState.claims[key] = claim;
  saveDailyState();
  saveInventory();

  w.u32(info.type).u32(id).u32(items.length);
  items.forEach(r => w.u32(r.id).u32(r.count));
  w.u32(equipInstances.length);
  equipInstances.forEach(({ reward, equip }) => w.u32(reward.id).u32(equip.leftTime).u32(now).u32(0));
  return w.out();
}
const SUMMON_PATH = path.join(__dirname, 'summon.json');
const DEFAULT_SUMMONS = [{ uniqueID: 900001, roleID: 1001, nick: '白玉狐', lv: 1, mp: 100, exp: 0, state: 1, turnback: 0, closety: 0, quality: 1, genesAtk: 0, genesHp: 0 }];
let summonState = { summons: DEFAULT_SUMMONS.map(s => ({ ...s })) };
try {
  const v = JSON.parse(fs.readFileSync(SUMMON_PATH, 'utf8'));
  if (v && Array.isArray(v.summons)) summonState = v;
} catch (e) {}
function saveSummons() {
  try { fs.writeFileSync(SUMMON_PATH, JSON.stringify(summonState, null, 1), 'utf8'); } catch (e) {}
}
function summonByID(id) { return summonState.summons.find(s => s.uniqueID === id) || null; }
function summonLoginInfo() {
  const active = summonState.summons.filter(s => s.state === 1 || s.state === 8);
  const w = writer();
  w.u16(active.length);
  for (const s of active) {
    w.u32(s.uniqueID).u32(s.roleID).u16(s.lv).fixed(s.nick, 16).u16(s.mp).u32(0).u32(s.exp).u8(s.state);
  }
  return w.out();
}
function summonListInfo() {
  const w = writer();
  w.u16(summonState.summons.length);
  for (const s of summonState.summons) {
    w.u32(s.uniqueID).u32(s.roleID).fixed(s.nick, 16).u16(s.lv).u16(s.mp).u32(0).u32(s.exp).u8(s.state);
    w.u32(s.turnback).u32(s.closety).u32(s.quality).u32(s.genesAtk).u32(s.genesHp);
    w.u32(0); // enchantedInfo count
    w.u32(0).u32(0); // genesSkill count + learned/normal skill count
    w.u16(0); // closed skill count
  }
  return w.out();
}
function summonPropsInfo(userID) {
  const w = writer();
  w.u16(summonState.summons.length);
  for (const s of summonState.summons) {
    w.u32(userID || 10001).u32(s.roleID).u16(s.lv).u32(0).u32(s.exp);
    w.u32(0).u32(0).u32(0).u32(s.quality).u32(0).u32(573).u32(100).u32(35).u32(135).u32(53).u32(50).u32(0);
    w.u32(0); // SummonPropInfo equip count
  }
  return w.out();
}
function serializeSummonBorn(s, success = true) {
  const w = writer();
  w.u32(success ? 0 : 1).u32(0); // succFlg, deleteID
  w.u32(s.roleID).u32(s.uniqueID).u16(s.lv).u32(0).u32(s.exp).u16(s.mp);
  w.fixed(s.nick, 16).u8(s.state).u32(s.quality).u32(s.genesAtk).u32(s.genesHp);
  // SummonPropInfo.readForMapIn 12 fields
  w.u32(0).u32(0).u32(0).u32(s.quality).u32(0).u32(573).u32(100).u32(35).u32(135).u32(53).u32(50).u32(0);
  w.u32(0); // enchantedInfo count
  w.u32(s.skillGene ? 1 : 0);
  if (s.skillGene) w.u32(s.skillGene);
  return w.out();
}
// 强化材料范围（ItemXMLInfo.FREE_MATERIAL 1540000-1549999 / PAY_MATERIAL 1740000-1749999）
const isStrengthenMaterial = (id) => (id >= 1540000 && id <= 1549999) || (id >= 1740000 && id <= 1749999);

module.exports = {
  gameEncrypt,
  gameDecrypt,
  writer,
  reader,
  getCoinBalance,
  setCoinBalance,
  addPurchasedItem,
  removePurchasedItem,
  getItemCount: (id) => PURCHASED.find((p) => p.id === id)?.count || 0,
  addPurchasedEquip,
  getRoleGrowth,
  setRoleGrowth,
  addRoleExp,
  expTotalForLevel,
  getRideID,
  getRideIDForEquip: (itemID) => ITEM_RIDE_IDS.get(itemID) || 0,
  getItemPrice: (id) => ITEM_PRICES.get(id) || 0,
  itemPriceCount: () => ITEM_PRICES.size,
  spawnItemDrop,
  summonLoginInfo,
  summonSnapshot: () => JSON.parse(JSON.stringify(summonState)),
  inventorySnapshot: () => JSON.parse(JSON.stringify({ items: PURCHASED, equips: [...getBaseEquipEntries(), ...PURCHASED_EQUIPS], equipped: EQUIPPED, coins: savedInventory.coins, rideID: savedInventory.rideID })),
  handlers: {
    // 2001 MAP_ENTER
    2001: (userID, req) => enterMapResp(userID, req),
    // 2003 MAP_PLAYERLIST：UserAddManager.addUserListForCity = [u32 count]
    2003: () => u32s(0),
    // 2005 MAP_HOME_INFO：[u32 userID][u32 summonCount]+home summon entries; no remote home users offline.
    2005: (userID, req) => {
      let targetID = userID || 10001;
      try { targetID = reader(req).u32() || targetID; } catch (e) {}
      return u32s(targetID, 0);
    },
    // 2006 ADVANCED: valid failure result prevents client EOF when unavailable requirements aren't modeled.
    2006: () => u32s(0),
    // 1005 SESSION_UPDATE：[u32 id][UTF8×32 session]
    1005: () => writer().u32(1).fixed('OFFLINE_SESSION_GFP_0123456789', 32).out(),
    // 2119 EXPEDITION_INFO：[u32 expeditionPoint][u32 medalPoint]
    2119: () => u32s(0, 0),
    // 2121 CHANGE_ROLE：[u32 roleEquipID] -> RideCmdListener [u32 userID][u32 roleEquipID].
    2121: (userID, req) => {
      let roleEquipID = 0;
      try { roleEquipID = reader(req).u32(); } catch (e) {}
      return u32s(userID || 10001, roleEquipID);
    },
    // 2123 CHANGE_RIDE：[u32 rideEquipID] -> [u32 userID][u32 rideEquipID][u32 endTime].
    2123: (userID, req) => {
      let rideEquipID = 0;
      try { rideEquipID = reader(req).u32(); } catch (e) {}
      const allowed = rideEquipID === 0 || getRides().some(e => e.itemID === rideEquipID);
      savedInventory.rideID = allowed ? rideEquipID : 0;
      saveInventory();
      return u32s(userID || 10001, savedInventory.rideID, 0);
    },
    // 2124 RIDE_LIST：[u32 count]+count×(rideEquipID,endTime,uniqueID).
    2124: () => {
      const rides = getRides();
      const w = writer();
      w.u32(rides.length);
      rides.forEach(e => w.u32(e.itemID).u32(e.endTime || 0).u32(e.leftTime));
      return w.out();
    },
    // 2213 DAILY_USE_TIME：[u32 id][u32 times]
    2213: () => u32s(0, 0),
    // 2220 GET_BUFF_TIME：[u32 count]
    2220: () => u32s(0),
    // 2101 MOUSE_MOVE / 2104 STAND：广播给其他玩家，自己无需响应体
    2101: () => Buffer.alloc(0),
    2104: () => Buffer.alloc(0),
    // 单人离线桩：客户端本地执行移动/跳跃；这些命令在官方服用于转发给其他在线用户。
    // 当前没有其他用户可转发，回空确认体即可，不应标记为未知命令。
    2103: () => Buffer.alloc(0), // MOVE
    2105: () => Buffer.alloc(0), // JUMP
    2451: () => Buffer.alloc(0), // PVP_MOVE
    2459: () => Buffer.alloc(0), // SUMMON_RAGE_SKILL (locally animated; no other player to relay to)
    // One-way client notifications/actions with no response listener. These operations normally
    // notify peers or an optional online service; in single-player offline mode there is no peer.
    999: () => Buffer.alloc(0),   // CONNECT_PROXY: no proxy endpoint in local mode
    2151: () => Buffer.alloc(0),  // FRIEND_ADD: no remote account
    2152: () => Buffer.alloc(0),  // FRIEND_ANSWER: no remote account
    2228: () => Buffer.alloc(0),  // TEAM_INVITE: no peer
    2248: () => Buffer.alloc(0),  // GLORY_FIGHT_RANK query has no local ranking peers
    2258: () => Buffer.alloc(0),  // STUDENT_ADD_CONNECT: no remote account
    2332: () => Buffer.alloc(0),  // TEAM_FIGHT_WAIT_RESPONSE: no team lobby
    2530: () => Buffer.alloc(0),  // STAGE_HIDDEN_OPENED notification
    2713: () => Buffer.alloc(0),  // TEAM_READY: no team
    2714: () => Buffer.alloc(0),  // TEAM_START_FIGHT: no team
    2716: () => Buffer.alloc(0),  // TEAM_QUIT: no team
    2732: () => Buffer.alloc(0),  // TEAM_INVITE_FRIEND: no peer
    2733: () => Buffer.alloc(0),  // TEAM_REPLY_INVITE: no incoming invite
    2832: () => Buffer.alloc(0),  // SEND_GROUP_INVITE_RESPONSE: no group
    2839: () => Buffer.alloc(0),  // SEND_GROUP_FIGHT_WAIT_RESPONSE: no group
    3066: () => Buffer.alloc(0),  // ENTER_OR_LEAVE_WATCH_FIGHT: no remote fight to watch
    7004: () => Buffer.alloc(0),  // USER_INFO_SURVEY telemetry
    8014: () => Buffer.alloc(0),  // MILU_INFO notification in an unused event map
    // 2055 VIP_MONTH_NUM：两个客户端面板把 ByteArray.position 设到 65 后 readByte()
    // 响应必须至少 66B；最后一个有符号 byte 为 VIP 月数（离线非 VIP=0）。
    2055: () => Buffer.alloc(66),

    // 2605 BAG_GETITEM：ItemListInfo = [u32 capacity][int count] + count×(itemID,itemNum)
    2605: () => {
      // OFFLINE-PATCH(背包)：PURCHASED 已是落盘的完整道具库存（含离线初始物品与购买/拾取结果）。
      // 强化材料走 2626 BAG_MATERIALS，这里只回普通道具
      const merged = {};
      for (const p of PURCHASED) if (!isStrengthenMaterial(p.id)) merged[p.id] = (merged[p.id] || 0) + p.count;
      const ids = Object.keys(merged);
      const w = writer();
      w.u32(60);
      w.u32(ids.length);
      ids.forEach((id) => w.u32(Number(id)).u32(merged[id]));
      return w.out();
    },
    // 2606 BAG_GETEQUIP：EquipListInfo = [u32 capacity][int count] + count×SingleEquipInfo
    // SingleEquipInfo: itemID,leftTime,duration,strengthenLV, jewelrys×5, gotTime,endTime,
    //                  skillID,skillRate,isEquiped, legend1..3, gildSkillID,
    //                  classType,classValue,ronglianMode,tradeMode, 6×reserved, enabledMagicWeaponID
    2606: () => {
      const w = writer();
      const baseEquips = getBaseEquipEntries();
      w.u32(60);              // capacity
      w.u32(baseEquips.length + PURCHASED_EQUIPS.length); // count
      baseEquips.forEach((e) => {
        w.u32(e.itemID);      // itemID
        w.u32(e.leftTime);    // leftTime（唯一 uid，2612 靠它匹配）
        w.u32(e.duration);    // duration
        w.u32(0);             // strengthenLV
        w.u32(0).u32(0).u32(0).u32(0).u32(0); // jewelrys ×5
        w.u32(e.gotTime || Math.floor(Date.now() / 1000)); // gotTimeInSecond
        w.u32(e.endTime);     // endTimeInSecond
        w.u32(0);             // skillID
        w.u32(0);             // skillRate
        w.u32(0);             // isEquiped
        w.u32(0).u32(0).u32(0); // legend1..3
        w.u32(0);             // gildSkillID
        w.u32(0).u32(0).u32(0).u32(0); // classType/classValue/ronglianMode/tradeMode
        w.u32(0).u32(0).u32(0).u32(0).u32(0).u32(0); // reserved ×6
        w.u32(0);             // enabledMagicWeaponID
      });
      // OFFLINE-PATCH(里程碑6 商城)：合并购买装备（onGetEquips 整体替换 _equipList，必须含购买装备否则丢失）
      PURCHASED_EQUIPS.forEach((e) => {
        w.u32(e.itemID);
        w.u32(e.leftTime);
        w.u32(e.duration);
        w.u32(0);             // strengthenLV
        w.u32(0).u32(0).u32(0).u32(0).u32(0); // jewelrys ×5
        w.u32(e.gotTime);
        w.u32(e.endTime);
        w.u32(0);             // skillID
        w.u32(0);             // skillRate
        w.u32(0);             // isEquiped
        w.u32(0).u32(0).u32(0); // legend1..3
        w.u32(0);             // gildSkillID
        w.u32(0).u32(0).u32(0).u32(0); // classType/classValue/ronglianMode/tradeMode
        w.u32(0).u32(0).u32(0).u32(0).u32(0).u32(0); // reserved ×6
        w.u32(0);             // enabledMagicWeaponID
      });
      return w.out();
    },
    // 2612 BAG_QUESTDURATION：ItemManager.updateCloths = [u32 count] + count×(leftTime, duration)
    2612: () => {
      const w = writer();
      const equips = [...getBaseEquipEntries(), ...PURCHASED_EQUIPS];
      w.u32(equips.length);
      equips.forEach((e) => w.u32(e.leftTime).u32(e.duration));
      return w.out();
    },
    // 2456 STAGE_QUIT：FightCmdListener.onQuit 读 [u8 reason][u32 fightResult][u32 punish][u32 doubleExpTimeLeft][u32 fumoPointsTotal]
    // OFFLINE-PATCH(里程碑6 战斗)：退出副本——原 UNHANDLED 返回空体，onQuit readUnsignedByte 越界抛异常→结算面板卡死。
    // 回 reason=0 正常 + fightResult=0 正常退出，客户端 onQuit 正常读完继续回主城流程。
    2456: () => {
      const w = writer();
      w.u8(0);   // reason
      w.u32(0);  // fightResult（0=正常退出）
      w.u32(0);  // punish
      w.u32(0);  // doubleExpTimeLeft
      w.u32(0);  // fumoPointsTotal
      return w.out();
    },
    // 2811 GET_GF_COINS：MapProcessAnimat.onGetUserGfCoins = [u32 coin×100]
    2811: () => u32s(123456789),
    2812: () => u32s(99999999),
    // 2629 ACTIVITY_EXCHANGE：ActivityExchangeAwardInfo = [u32 type][u32 id][u32 delCnt][u32 addCnt]
    2629: (userID, req) => {
      let id = 0;
      try { id = reader(req).u32(); } catch (e) {}
      return u32s(0, id, 0, 0);
    },
    // 2816 BUY_MALL_ITEMS：BaseExchangeModule.onBuyItemSuccess = [u32 gfCoin×100][u32 x][u32 y][u32 itemID][u32 itemCount]
    // 请求：[u32 storeId][u32 count][u32 restLen]+rest[]（里程碑5：商城购买——给足通宝，返回所购货币道具）
    2816: (userID, req) => {
      let count = 1, itemID = 1700124; // 默认 1 通宝（1700124=1 通宝，COINS_ID 映射）
      try {
        const r = reader(req);
        r.u32();          // storeId
        count = r.u32();  // count
        const restLen = r.u32();
        if (restLen >= 1) itemID = r.u32(); // rest[0] = 购买的物品ID
      } catch (e) {}
      // OFFLINE-PATCH(里程碑6 商城)：记录购买道具，供 2605 BAG_GETITEM 返回
      // onBuyItemSuccess 会 ItemManager.addItem(itemID,count) 入内存背包，但 onGetItems(2605) 用服务器列表整体替换
      // _itemList，若 2605 不含购买道具则下次打开背包时丢失 → 桩合并返回
      addPurchasedItem(itemID, count);
      const w = writer();
      w.u32(9999999 * 100); // gfCoin×100：给足通宝，购买流程继续
      w.u32(0);             // x
      w.u32(0);             // y
      w.u32(itemID);        // itemID（购买的道具）
      w.u32(count);         // itemCount
      return w.out();
    },
    // 2819 BUY_SHOPPING_CART：ShoppingCartManager.buyAllShopCart 商城(Mall)结算
    // 请求：[u32 payType][u32 count]+count×(u32 storeID, u32 num)
    // 响应（onBuyShoppingCart）：[u32 gfCoin][u32 未用货币][u32 equipCount]+equip×(itemID,leftTime,gotTime,endTime)
    //                          +[u32 itemCount]+item×(itemID,itemNum)
    // OFFLINE-PATCH(里程碑6 商城)：商城购买未实现→UNHANDLED 空体，客户端 onBuyShoppingCart 解析失败→道具不入包。
    // 实现：storeID→itemID 映射分装备段(addEquip)/道具段(addItem)，并记录购买供 2605/2606 合并返回。
    2819: (userID, req) => {
      const buys = [];
      try {
        const r = reader(req);
        r.u32(); // payType
        const n = r.u32();
        for (let i = 0; i < n; i++) { const sid = r.u32(); const num = r.u32(); buys.push({ sid, num }); }
      } catch (e) {}
      const now = Math.floor(Date.now() / 1000);
      const equips = [];
      const items = [];
      for (const { sid, num } of buys) {
        const info = STORE_MAP[sid];
        if (!info) continue;
        const amount = num * Math.max(1, info.count || 1);
        if (info.seg === 'equip') {
          for (let i = 0; i < amount; i++) equips.push({ itemID: info.itemID });
        } else items.push({ itemID: info.itemID, num: amount });
      }
      const w = writer();
      w.u32(9999999 * 100); // gfCoin×100：给足通宝
      w.u32(0);             // 未用货币ID（removeItem 参数，0=不移除）
      w.u32(equips.length);
      for (const e of equips) {
        const equip = addPurchasedEquip(e.itemID, now);
        w.u32(e.itemID);    // itemID
        w.u32(equip.leftTime); // leftTime（唯一 uid）
        w.u32(now);         // gotTimeInSecond
        w.u32(0);           // endTimeInSecond
      }
      w.u32(items.length);
      for (const it of items) {
        w.u32(it.itemID);   // itemID
        w.u32(it.num);      // itemNum
        // 记录购买道具（2605 BAG_GETITEM / 2626 材料 合并返回）
        addPurchasedItem(it.itemID, it.num);
      }
      saveInventory();
      return w.out();
    },
    // 2602 BAG_BUYEQUIP：请求 [u32 shopID][u8 type][u32 count]+count×itemID。
    // EquipBuyInfo response = [u8 type][u32 restCoin][u32 count]+count×(itemID,leftTime)。
    2602: (userID, req) => {
      let type = 0;
      const itemIDs = [];
      try {
        const r = reader(req);
        r.u32(); // shopID
        type = r.u8();
        const n = r.u32();
        for (let i = 0; i < n; i++) { const id = r.u32(); if (id) itemIDs.push(id); }
      } catch (e) {}
      const totalCost = type === 0 ? itemIDs.reduce((sum, id) => sum + (ITEM_PRICES.get(id) || 0), 0) : 0;
      let balance = getCoinBalance();
      if (type === 0 && balance >= totalCost) {
        balance -= totalCost;
        setCoinBalance(balance);
      } else if (type === 0 && totalCost > balance) {
        itemIDs.length = 0;
      }
      const now = Math.floor(Date.now() / 1000);
      const equips = itemIDs.map((id) => ({ itemID: id, leftTime: addPurchasedEquip(id, now).leftTime }));
      const w = writer();
      w.u8(type).u32(getCoinBalance()).u32(equips.length);
      equips.forEach((e) => w.u32(e.itemID).u32(e.leftTime));
      saveInventory();
      return w.out();
    },
    // 2601 BAG_BUYITEM：[u32 shopID][u32 itemID][u32 count]
    // ItemBuyInfo response = [u32 restCoin][u32 itemID][u32 count].
    2601: (userID, req) => {
      let shop = 0, itemID = 0, count = 1;
      try { const r = reader(req); shop = r.u32(); itemID = r.u32(); count = r.u32(); } catch (e) {}
      const price = ITEM_PRICES.get(itemID) || 0;
      const total = price * count;
      const balance = getCoinBalance();
      if (itemID && count && balance >= total) {
        setCoinBalance(balance - total);
        addPurchasedItem(itemID, count);
      } else {
        count = 0;
      }
      void shop;
      return u32s(getCoinBalance(), itemID, count);
    },
    // 2609 BAG_USEMEDICINE：[u32 itemID] -> response [u32 itemID].
    // ItemManager.onMedicineUse removes one, then applies the configured item effect locally.
    2609: (userID, req) => {
      let itemID = 0;
      try { itemID = reader(req).u32(); } catch (e) {}
      if (itemID) removePurchasedItem(itemID, 1);
      return u32s(itemID);
    },
    // 2607 BAG_USESKILLBOOK：[u32 itemID] -> [u32 itemID][u32 remainingSkillPoints].
    2607: (userID, req) => {
      let itemID = 0;
      try { itemID = reader(req).u32(); } catch (e) {}
      if (itemID) removePurchasedItem(itemID, 1);
      return u32s(itemID, 0);
    },
    // 2610 BAG_DESTROYITEM：[u32 itemID][u32 count] -> same pair; inventory manager removes it locally.
    2610: (userID, req) => {
      let itemID = 0, count = 0;
      try { const r = reader(req); itemID = r.u32(); count = r.u32(); } catch (e) {}
      const removed = itemID ? removePurchasedItem(itemID, count) : 0;
      return u32s(itemID, removed);
    },
    // 2611 BAG_DESTROYEQUIP：[u32 itemID][u32 leftTime] -> same pair; supports purchased and default equips.
    2611: (userID, req) => {
      let itemID = 0, leftTime = 0;
      try { const r = reader(req); itemID = r.u32(); leftTime = r.u32(); } catch (e) {}
      if (itemID) removePurchasedEquip(itemID, leftTime);
      return u32s(itemID, leftTime);
    },
    // 2615 EQUIP_SERVICE: [mainCount][summonCount] + pairs(itemID,leftTime),
    // EquiptRepairInfo=[coins][mainCount][summonCount]+each(itemID,leftTime,duration).
    2615: (userID, req) => {
      let main = [], summon = [];
      try {
        const r = reader(req);
        const mainCount = r.u32(), summonCount = r.u32();
        for (let i = 0; i < mainCount; i++) main.push({ itemID: r.u32(), leftTime: r.u32() });
        for (let i = 0; i < summonCount; i++) summon.push({ itemID: r.u32(), leftTime: r.u32() });
      } catch (e) { main = []; summon = []; }
      const w = writer();
      w.u32(getCoinBalance()).u32(main.length).u32(summon.length);
      for (const e of [...main, ...summon]) {
        const owned = findEquip(e.itemID, e.leftTime);
        w.u32(e.itemID).u32(e.leftTime).u32(owned ? 200 : 0); // client repair callback multiplies duration by 50
      }
      return w.out();
    },
    // 2615 EQUIP_SERVICE: [mainCount][summonCount] + pairs(itemID,leftTime),
    // response EquiptRepairInfo=[coins][mainCount][summonCount]+each(itemID,leftTime,duration).
    2615: (userID, req) => {
      let main = [], summon = [];
      try {
        const r = reader(req);
        const mainCount = r.u32(), summonCount = r.u32();
        for (let i = 0; i < mainCount; i++) main.push({ itemID: r.u32(), leftTime: r.u32() });
        for (let i = 0; i < summonCount; i++) summon.push({ itemID: r.u32(), leftTime: r.u32() });
      } catch (e) { main = []; summon = []; }
      const w = writer();
      w.u32(getCoinBalance()).u32(main.length).u32(summon.length);
      for (const e of [...main, ...summon]) {
        const owned = findEquip(e.itemID, e.leftTime);
        const duration = owned ? (owned.duration || 10000) : 10000;
        w.u32(e.itemID).u32(e.leftTime).u32(Math.max(1, Math.floor(duration / 50)));
      }
      return w.out();
    },
    // 2457 ITEM_PICKUP：[u32 dropOnlyID][u32 reserved] -> [u32 count]+count×(u8 success,dropID,itemOnlyID,itemCount).
    2457: (userID, req) => {
      let dropID = 0;
      try { dropID = reader(req).u32(); } catch (e) {}
      const drop = ITEM_DROPS.get(dropID);
      const w = writer();
      if (!drop) return w.u32(0).out();
      ITEM_DROPS.delete(dropID);
      if (drop.count > 0) addPurchasedItem(drop.itemID, drop.count);
      w.u32(1).u8(1).u32(drop.onlyID).u32(drop.onlyID).u32(drop.count);
      return w.out();
    },
    // 2604 CHANGE_CLOTH: request=[u32 count]+count×(itemID,leftTime); response is ChangeClothInfo clothes+fashion vectors.
    2604: (userID, req) => {
      const entries = [];
      try {
        const r = reader(req);
        const n = r.u32();
        for (let i = 0; i < n; i++) {
          const itemID = r.u32(), leftTime = r.u32();
          const equip = findEquip(itemID, leftTime);
          if (equip) entries.push({ ...equip, part: ITEM_EQUIP_PARTS.get(itemID) || 0 });
        }
      } catch (e) {}
      EQUIPPED.length = 0;
      for (const e of entries) EQUIPPED.push({ itemID: e.itemID, leftTime: e.leftTime });
      saveInventory();
      const clothes = entries.filter(e => e.part < 21 || e.part > 29);
      const fashions = entries.filter(e => e.part >= 21 && e.part <= 29);
      const w = writer();
      w.u32(clothes.length);
      clothes.forEach(e => writeClothEquip(w, e));
      w.u32(fashions.length);
      fashions.forEach(e => writeFashionEquip(w, e));
      return w.out();
    },
    // 2626 BAG_MATERIALS：MaterialsListInfo = [int count] + count×SingleItemInfo(u32 itemID,u32 itemNum)
    // OFFLINE-PATCH(里程碑6 商城)：返回购买强化材料（onMaterials 会整体替换 _materialsList，必须含购买材料否则丢失）
    2626: () => {
      const mats = PURCHASED.filter((p) => isStrengthenMaterial(p.id));
      const w = writer();
      w.u32(mats.length);
      mats.forEach((p) => w.u32(p.id).u32(p.count));
      return w.out();
    },
    // 2702 SKILL_LIST：[u32 skillPoint][int count] + count×(id,lv,sp)
    2702: () => {
      const w = writer();
      w.u32(0);            // skillPoint
      w.u32(SKILLS.length); // count
      SKILLS.forEach((id) => w.u32(id).u32(1).u32(0));
      return w.out();
    },
    // 2608 ITEM_QUICK：4 × KeyInfo.setItem(funcID,dataID)
    2608: () => u32s(0, 0, 0, 0, 0, 0, 0, 0),
    // 2305 SUMMON_LIST：UserSummonInfos.readForActorList 的 SummonInfo 列表，持久化白玉狐 companion。
    2305: () => summonListInfo(),
    // 2312 SUMMON_LIST_PROP：SummonPropInfo list（[u16 count]+properties/equips）。
    2312: (userID) => summonPropsInfo(userID),
    // 2304 SUMMON_USE：[uniqueID][state] -> [uniqueID][state]，切换选中/跟随状态。
    2304: (userID, req) => {
      let id = 0, state = 0;
      try { const r = reader(req); id = r.u32(); state = r.u32(); } catch (e) {}
      const s = summonByID(id);
      if (s) {
        for (const other of summonState.summons) if (other.uniqueID !== id && (other.state === 1 || other.state === 8)) other.state = 0;
        s.state = state;
        saveSummons();
      }
      return u32s(id, s ? state : 0);
    },
    // 2306 SUMMON_CALL：[u8 state] -> [u8 state]。
    2306: (userID, req) => {
      let state = 2;
      try { state = reader(req).u8(); } catch (e) {}
      const current = summonState.summons.find(s => s.state === 1 || s.state === 8) || summonState.summons[0];
      if (current) { current.state = state; saveSummons(); }
      return writer().u8(state).out();
    },
    // 2301 SUMMON_HATCH：[u32 hatchItemID] -> SummonInfo.readForBorn。
    2301: (userID, req) => {
      let itemID = 0;
      try { itemID = reader(req).u32(); } catch (e) {}
      const hatch = SUMMON_HATCHES[itemID];
      const have = PURCHASED.find(p => p.id === itemID)?.count || 0;
      if (!hatch || hatch.level > ROLE_LV || have < 1) {
        if (have > 0) removePurchasedItem(itemID, 1); // client consumes the hatch item on either result
        return serializeSummonBorn({ roleID: hatch ? hatch.summonID : 0, uniqueID: 0, lv: 1, exp: 0, mp: 0, nick: '', state: 0, quality: 1, genesAtk: 0, genesHp: 0, skillGene: 0 }, false);
      }
      removePurchasedItem(itemID, 1);
      const cfg = SUMMON_CONFIG[hatch.summonID] || {};
      const uniqueID = summonState.summons.reduce((max, s) => Math.max(max, Number(s.uniqueID) || 0), 900000) + 1;
      const summon = { uniqueID, roleID: hatch.summonID, nick: cfg.name || '仙兽', lv: 1, mp: 0, exp: 0, state: 0, turnback: 0, closety: 0, quality: 1, genesAtk: 0, genesHp: 0, skillGene: cfg.skillGene || 0 };
      summonState.summons.push(summon);
      saveSummons();
      return serializeSummonBorn(summon, true);
    },
    // 2307 SUMMON_EVOLVE：[uniqueID] -> [uniqueID][newRoleID][skillCount][skills].
    // Follow the client XML stage sequence (roleID+1, same summon Type, current Lv >= NextLv) and consume configured item cost.
    2307: (userID, req) => {
      let id = 0;
      try { id = reader(req).u32(); } catch (e) {}
      const s = summonByID(id);
      let newRoleID = s ? s.roleID : 0;
      if (s) {
        const current = SUMMON_CONFIG[s.roleID];
        const next = SUMMON_CONFIG[s.roleID + 1];
        if (current && next && next.type === current.type && s.lv >= current.nextLv) {
          const need = next.needItem || 0;
          const needCount = next.needItemCount || 0;
          if (!need || (PURCHASED.find(p => p.id === need)?.count || 0) >= needCount) {
            if (need && needCount) removePurchasedItem(need, needCount);
            s.roleID = next.id;
            newRoleID = next.id;
            saveSummons();
          }
        }
      }
      return u32s(id, newRoleID, 0); // no server-granted skills for the starter summon
    },
    // 2303 SUMMON_FEED: request [itemID][itemCount][count]+replacedIDs; response echoes item id/count,
    // removed summon count and updated SummonInfo.readForSimple.
    2303: (userID, req) => {
      let itemID = 0, itemCount = 0;
      try { const r = reader(req); itemID = r.u32(); itemCount = r.u32(); } catch (e) {}
      if (itemID && itemCount) removePurchasedItem(itemID, itemCount);
      const s = summonState.summons[0];
      return Buffer.concat([u32s(itemID, itemCount, 0), serializeSummonBorn(s || { roleID: 0, uniqueID: 0, lv: 1, exp: 0, mp: 0, nick: '', state: 0, quality: 1, genesAtk: 0, genesHp: 0, skillGene: 0 }, !!s)]);
    },
    // 2323 SUMMON_POWERUP: super-evolution result [u8 success][u32 coins][u32 delItemCount]+pairs
    //                       +[u32 delSummonCount]+ids+[u32 newSummonCount]+bornInfos.
    2323: (userID, req) => {
      const w = writer();
      w.u8(1);           // success
      w.u32(getCoinBalance());
      w.u32(0);          // item deltas
      w.u32(0);          // summon ids removed
      w.u32(0);          // new summons
      return w.out();
    },
    // 2325 SUMMON_ENCHANT: [u32 delItemCount]+pairs(itemID,count)+[u32 replaceID]+SummonInfo.readForBorn.
    2325: (userID, req) => {
      const s = summonState.summons[0];
      return Buffer.concat([u32s(0, 0), serializeSummonBorn(s || { roleID: 0, uniqueID: 0, lv: 1, exp: 0, mp: 0, nick: '', state: 0, quality: 1, genesAtk: 0, genesHp: 0, skillGene: 0 }, !!s)]);
    },
    // 4300 SUMMON_LEARN_SKILL: [skillID][delItemID][delItemCount] and a learned skill may be added locally.
    4300: (userID, req) => {
      let skillID = 0;
      try { skillID = reader(req).u32(); } catch (e) {}
      return u32s(skillID, 0, 0);
    },
    // 2315 SUMMON_FREE：[uniqueID][releaseType] -> [uniqueID][result] and remove from persistent roster.
    2315: (userID, req) => {
      let id = 0, releaseType = 0;
      try { const r = reader(req); id = r.u32(); releaseType = r.u32(); } catch (e) {}
      const i = summonState.summons.findIndex(s => s.uniqueID === id);
      if (i >= 0) summonState.summons.splice(i, 1);
      saveSummons();
      return u32s(id, i >= 0 ? 0 : 1);
    },
    // 2319 SUMMON_STORAGE：[uniqueID][state] -> echo pair and persist state.
    2319: (userID, req) => {
      let id = 0, state = 0;
      try { const r = reader(req); id = r.u32(); state = r.u32(); } catch (e) {}
      const s = summonByID(id);
      if (s) { s.state = state; saveSummons(); }
      return u32s(id, s ? state : 0);
    },
    // 3005 SUMMON_HOME_STATE：[uniqueID][state] -> echo pair and persist home/bag state.
    3005: (userID, req) => {
      let id = 0, state = 0;
      try { const r = reader(req); id = r.u32(); state = r.u32(); } catch (e) {}
      const s = summonByID(id);
      if (s) { s.state = state; saveSummons(); }
      return u32s(id, s ? state : 0);
    },
    // 2671 MAIL_LIST：[u32 count]
    2671: () => u32s(0),
    // 2201 TASK_ACCEPT：TasksManager.onAcceptServer = [u32 taskId][u32 groupId?]
    2201: (userID, req) => {
      let tid = 0;
      try { tid = reader(req).u32(); } catch (e) {}
      return u32s(tid >>> 0, 0);
    },
    // 2202 TASK_COMPLETE：TaskCompleteInfo [taskID][skillCnt][rewardCnt][equipCnt]
    2202: (userID, req) => {
      let tid = 0;
      try { tid = reader(req).u32(); } catch (e) {}
      const w = writer();
      w.u32(tid >>> 0);
      w.u32(0);
      w.u32(0);
      w.u32(0);
      return w.out();
    },
    // 2203 TASK_GET_BUF：TaskBufInfoList = [u32 count]（里程碑5：必须 ≥4 字节，空体会 EOFError）
    2203: () => u32s(0),
    // 2204 TASK_ADD_BUF
    2204: () => Buffer.alloc(0),
    // 2206 TASK_QUIT
    2206: () => Buffer.alloc(0),
    // 2208 DAILY_TASK_ACCEPT
    2208: () => Buffer.alloc(0),
    // 2209 DAILY_ACTIVITY：[u32 dailyID] -> DailyActiveAwardInfo(type,id,itemCount,items,equipCount,equips).
    // Data comes from the current client's embedded DailyActivityXMLInfo and claim limits persist per day/week/month/lifetime.
    2209: (userID, req) => {
      let id = 0;
      try { id = reader(req).u32(); } catch (e) {}
      return buildDailyActivityAward(id);
    },
    // 2186 TRIGGER_BOX: event outcome + reward item/count; offline treasure boxes yield one healing pill.
    2186: () => {
      addPurchasedItem(1303001, 1);
      return u32s(1, 1303001, 1); // eventType=reward, itemID, count
    },
    // 2261 BATCH_DAILY_ACTIVITY is the bag batch-use path for the same daily restriction/reward.
    2261: (userID, req) => {
      let id = 0;
      try { id = reader(req).u32(); } catch (e) {}
      return buildDailyActivityAward(id);
    },
    // 2270 TOLLGATE_AWARD_POINT: TollgateAwardPointInfo=[tollgateID][first][second][third].
    2270: (userID, req) => {
      let stageID = 0;
      try { stageID = reader(req).u32(); } catch (e) {}
      return u32s(stageID, 0, 0, 0);
    },
    // 2271 GET_TOLLGATE_AWARD: ActivityExchangeAwardInfo, empty reward when this local save has no unclaimed path award.
    2271: (userID, req) => {
      let awardID = 0;
      try { awardID = reader(req).u32(); } catch (e) {}
      return u32s(0, awardID, 0, 0);
    },
    // 1002 WEB_SESSION: session payload [utf8×32]; offline session constant.
    1002: () => Buffer.from('OFFLINE_SESSION_GFP_0123456789ABCDEF', 'utf8').subarray(0, 32),
    // 1016 REQ_IS_SET_PAY_PASSWORD / 1003 password check: [u8 set] (offline never asks for a password).
    1016: () => writer().u8(0).out(),
    1003: () => writer().u8(0).out(),
    // 1013 CHANGE_ONLINE / 1014 LOGIN_CHANGE_ONLINE: no-op in a single local server.
    1013: () => Buffer.alloc(0),
    1014: () => Buffer.alloc(0),
    // 2011 ADVANCED3: result [u32 newRoleType][u32 secondTurnBackType]; unchanged offline.
    2011: () => u32s(0, 0),
    // 2113 ESCORT_SELECT_ESCORT_TYPE: [u32 escortID][u32 cost].
    2113: (userID, req) => {
      let route = 0; try { route = reader(req).u32(); } catch (e) {}
      return u32s(route, 0);
    },
    // 2114 ESCORT_START: [u32 escortID][u32 cost][u32 itemID] (item added locally via setStartEscort).
    2114: (userID, req) => {
      let route = 0; try { route = reader(req).u32(); } catch (e) {}
      return u32s(route, 0, 1302002);
    },
    // 2115 ESCORT_END: [u32 escortID].
    2115: () => u32s(0),
    2120: () => Buffer.alloc(0),
    // 2149 FRIEND_SEARCH: no remote accounts; return empty [u32 count][u32 code].
    2149: () => u32s(0, 0),
    // 2160 ALLOWORFORBID_ADD_FRIEND: [u32 flag] echo.
    2160: (userID, req) => { let flag = 0; try { flag = reader(req).u32(); } catch (e) {} return u32s(flag); },
    // 2227 TEAM_CREATE: no peers, report failed creation [u32 teamID=0].
    2227: () => u32s(0),
    2230: () => u32s(0),
    2238: () => u32s(0),
    // 2249 SINGLE_ACTIVITY_RANK: [rankType][myRank][score][u32 count]
    2249: (userID, req) => { let t = 0; try { t = reader(req).u32(); } catch (e) {} return u32s(t, 0, 0, 0); },
    // 2255 MASTER_GET_APPRENTICE_INFO: [u32 count]+ count×(5×u32) -> empty offline.
    2255: () => u32s(0),
    // 2260 SNOW_CARNIVAL_GET_LIST: [u32 count] -> empty.
    2260: () => u32s(0),
    // 2277 RUNMATCH_BOX_EVENT / 2470 DRAGON_MAZE_BOX: reward event result.
    2277: () => u32s(1, 1303001, 1, 0),
    2470: () => u32s(1303001),
    // 2290 PICK_FLOWER: no-op result.
    2290: () => Buffer.alloc(0),
    // 2476 ACTION_SKILL_STOP: skill stop broadcast [u8×4]+u32s -> safe zeroed body.
    2476: () => Buffer.alloc(24),
    // 2477 HORSE_EXTRA_ATK: [u32 atkID] echo.
    2477: () => u32s(0),
    // 2529 STAGE_HIDDEN_STATE_CHANGE: [u32 id][u32 state].
    2529: (userID, req) => { let id = 0; try { id = reader(req).u32(); } catch (e) {} return u32s(id, 0); },
    // 2624 SUB_CAREER_APPLY: [u32 result][u32 type].
    2624: () => u32s(1, 0),
    // 2635 EXCHANGE_GOLD: [type][fromID][toID][rate][result]; gold exchange disabled offline.
    2635: () => u32s(0, 0, 0, 0, 0),
    // 2810 MIMI_AWARD: [u32 id][u32 count].
    2810: () => u32s(0, 0),
    // 2927 CATCH_GHOST_SIGN: [u32 result].
    2927: () => u32s(0),
    // 3023 SUMMON_AI_CHANGE: [u32 state] echo.
    3023: (userID, req) => { let s = 0; try { s = reader(req).u32(); } catch (e) {} return u32s(s); },
    // 3003 MINIROOM_LEAVE: [u32×7] (room result) -> zeroed body of that size.
    3003: () => Buffer.alloc(28),
    // 3010/3017 minigame plants init/reap: count-based responses -> 0 count.
    3010: () => u32s(0),
    3017: () => u32s(0),
    // 3030-3033 SNOWMAN: info=[u32×4], add=[u32×3], clamp=[u32×4], reward=[u32].
    3030: () => u32s(0, 0, 0, 0),
    3031: () => u32s(0, 0, 0),
    3032: () => u32s(0, 0, 0, 0),
    3033: () => u32s(0),
    // 3041 WULIN_APPLY / 4260 GLORY_FIGHT_APPLY: [u32 result].
    3041: () => u32s(0),
    4260: () => u32s(0),
    // 3052/3055/3062/3064/3065 matrix and watch-fight queries -> empty/zeroed lists offline.
    3052: () => u32s(0),
    3055: () => Buffer.alloc(0),
    3062: () => u32s(0, 0, 0),
    3064: () => u32s(0),
    3065: () => u32s(0, 0, 0, 0),
    3057: () => u32s(0, 0),
    3060: () => Buffer.alloc(0),
    // 4001/4002 trade map enter/leave -> [u32 result].
    4001: () => u32s(0),
    4002: () => Buffer.alloc(0),
    // 4004/4005 personal store close/stop -> [u32 result].
    4004: () => u32s(0),
    4005: () => u32s(0),
    // 4006/4010 store item list [u32 count]+count×(12×u32); empty offline.
    4006: () => u32s(0),
    4010: () => u32s(0),
    // 4007 STORE_ITEM_BUY -> [u32×4] result.
    4007: () => u32s(0, 0, 0, 0),
    // 4009 GET_STORE_LIST -> [u32 count] empty.
    4009: () => u32s(0),
    // 4011/4012 store style/name -> [u32 result]+[utf8×32] echo-safe.
    4011: () => Buffer.concat([u32s(0), Buffer.alloc(32)]),
    4012: () => Buffer.concat([u32s(0), Buffer.alloc(32)]),
    4015: () => u32s(0),
    // 4238 ACTIVITY_INFO -> [u32×2].
    4238: () => u32s(0, 0),
    // 4240 PUZZLE_ALWAYSRIGHT_SET -> [u32 result].
    4240: () => u32s(0),
    // 4245 VAR_RANK / 4306 RANK_SUMRACE_SUM -> empty/zeroed rank lists.
    4245: () => u32s(0, 0),
    4306: () => u32s(0, 0, 0, 0, 0),
    // 4261 GLORY_FIGHT_ROOMINFO -> [u32×3].
    4261: () => u32s(0, 0, 0),
    // 4268/4271 PUZZLE answers -> [u32×3] result.
    4268: () => u32s(0, 0, 0),
    4271: () => u32s(0, 0, 0),
    // 4275 ZAZEN_STOP -> [u32×2].
    4275: () => u32s(0, 0),
    // 4297 ITEM_DETAIL -> 19×u32 item detail (zeroed; client fills name via ItemXMLInfo).
    4297: () => Buffer.alloc(19 * 4),
    // 4309/4310 four-year TB info -> empty/[u32].
    4309: () => Buffer.alloc(0),
    4310: () => u32s(0),
    // 4315 ZHENG_GU_CMD: 20B ZhengGuInfo with sourceUID=0 (local no-op).
    4315: () => Buffer.alloc(20),
    // 5001-5018 city war: no war instance offline; return zeroed result bodies.
    5001: () => Buffer.concat([Buffer.alloc(16 + 16), u32s(0, 0, 0)]),
    5002: () => Buffer.concat([u32s(0), Buffer.alloc(16)]),
    5004: () => u32s(0, 0, 0, 0),
    5005: () => Buffer.alloc(0),
    5006: () => u32s(0, 0, 0, 0, 0, 0),
    5015: () => u32s(0, 0),
    5018: () => u32s(0, 0, 0, 0),
    // 8013 MILU_SUBMIT_BOX -> [u32×6] result.
    8013: () => u32s(1, 1303001, 1, 0, 0, 0),
    // 8018 TEXT_BROADCAST_MSG -> 2×u32 + 128B text.
    8018: () => Buffer.concat([u32s(0, 0), Buffer.alloc(128)]),
    // 8026 ACCOUNT_BINDING_STATUS -> empty.
    8026: () => Buffer.alloc(0),
    // 8028 SET_SEC_QUES_CMD：密保问题设置（客户端面板偶发请求）；空成功响应避免 UNHANDLED。
    8028: () => Buffer.alloc(0),
    // 2950 MAGIC_CHANGE_ACTIVATE: client sends single-shot, no listener; explicit ack avoids UNHANDLED.
    2950: () => Buffer.alloc(0),
    // 2701 SKILL_QUICK: request [count]+pairs(dataID,funcID); response echoes KeyInfo list (dataID,lv,funcID).
    2701: (userID, req) => {
      const keys = [];
      try {
        const r = reader(req);
        const n = Math.min(r.u32(), 16);
        for (let i = 0; i < n; i++) keys.push({ dataID: r.u32(), funcID: r.u32() });
      } catch (e) {}
      const list = keys.length ? keys : SKILLS.map((id, i) => ({ dataID: id, funcID: i }));
      const w = writer();
      w.u32(list.length);
      list.forEach(k => w.u32(k.dataID).u32(1).u32(k.funcID));
      return w.out();
    },
    // 2704 LEARN_SKILL: response [skillID][skillLv][delItemID][delItemCount][points].
    2704: (userID, req) => {
      let skillID = 0;
      try { skillID = reader(req).u32(); } catch (e) {}
      return u32s(skillID || SKILLS[0], 1, 0, 0, 0);
    },
    // 2262 BATCH_ACTIVITY_EXCHANGE: ActivityExchangeAwardInfo=[type][id][delCnt][addCnt] (no deltas offline).
    2262: (userID, req) => {
      let id = 0;
      try { id = reader(req).u32(); } catch (e) {}
      return u32s(0, id, 0, 0);
    },
    // 4247 ITEM_EXCHANGE_SCORE: same award-info shape.
    4247: (userID, req) => {
      let id = 0;
      try { id = reader(req).u32(); } catch (e) {}
      return u32s(0, id, 0, 0);
    },
    // 2222 TOP_UP_CONIN: echo [activityID][coins][huntPoints] for the snow/top-up button.
    2222: (userID, req) => {
      let activity = 0, coins = 0, points = 0;
      try { const r = reader(req); activity = r.u32(); coins = r.u32(); points = r.u32(); } catch (e) {}
      if (coins > 0) setCoinBalance(getCoinBalance() + coins);
      return u32s(activity, coins, points);
    },
    // 2827 ACTIVITY_EXCHANGES_LIMITCOUNT: ServerUniqDataInfo, report no per-user limits.
    2827: () => u32s(0, 0),
    // 2825 SERVER_BUFF_UPDATE: server-side buff state, none locally.
    2825: () => Buffer.alloc(0),
    // 4018 CHAT: in a single-user session echo the locally sent message as ChatInfo.
    // Request=[type][toID][byteLength][UTF8 message + trailing '0']; no remote recipients exist.
    4018: (userID, req) => {
      let type = 0, toID = 0, msg = Buffer.alloc(0);
      try {
        const r = reader(req);
        type = r.u32(); toID = r.u32();
        const len = r.u32();
        msg = req.subarray(r.pos, Math.min(req.length, r.pos + len));
        if (msg.length && msg[msg.length - 1] === 0x30) msg = msg.subarray(0, msg.length - 1);
      } catch (e) {}
      const w = writer();
      w.u32(userID || 10001).u32(currentRoleCreateTime()).fixed(currentRoleNick(), 16).u32(toID).u32(type).u32(msg.length).raw(msg);
      return w.out();
    },
    // 2211 TASK_ACTIVITY_ACCEPT
    2211: (userID, req) => {
      let tid = 0;
      try { tid = reader(req).u32(); } catch (e) {}
      return u32s(tid >>> 0, 0);
    },
    // 2268 TASK_ACTIVITY_COMPLETE
    2268: (userID, req) => {
      let tid = 0;
      try { tid = reader(req).u32(); } catch (e) {}
      const w = writer();
      w.u32(tid >>> 0); w.u32(0); w.u32(0); w.u32(0);
      return w.out();
    },
    // 2219 SWAPACTION_TIMES
    2219: (userID, req) => {
      let id = 0;
      try { id = reader(req).u32(); } catch (e) {}
      return u32s(id, 1, 1, 0);
    },
    // 2820 HONOR_LIST：[u32 userID][u32 createTime][u32 count]
    2820: (userID) => u32s(userID, 1000, 0),
    // 2822 TITLE_LIST：[u32 count] + count×TitleInfo
    2822: () => u32s(0),
    // 2826 SERVER_BUFF_READ：7 × byte（键盘模式/音乐/…）
    2826: () => Buffer.from([1, 0, 0, 0, 0, 0, 0]),
    // 2902 GET_ACTIVITY_INFO：ActivityType 0（不匹配任何活动）
    2902: () => u32s(0),
    // 4246 ACTIVITY_SCORE_INFO：[u32 count] + count×(id,score)
    4246: () => u32s(0),
    // 4272 PUZZLE_INFO：必须回一个既不等于 0、也不等于 28/29 的 id，
    // 否则 ShaoDangMananger 会陷入 4272→2901→4272 的死循环（id=0 时 sendBuffer）
    4272: () => u32s(0xffffffff),
    // 2545 HEROMEET_SIMPLE_INFO：[u32 heroTermID][u32 count]
    2545: () => u32s(0, 0),
    // 2560 CARD_REQUEST_DATA：[u32 count]
    2560: () => u32s(0),
    // 3051 WuLin_APPLYED_LOGIN：[u32 wulinID]
    3051: () => u32s(0),
    // 8112 ITEM_DELIVERY_VIEWS：[u32 count]
    8112: () => u32s(0),
    // 8113 STATISTICS：无监听，回空体
    8113: () => Buffer.alloc(0),
    // 8115 CHAIN_COMPLETE_COUNT：[u32 count]
    8115: () => u32s(0),
    // 8117 FIGHT_POWER_INFO：11 × u32
    8117: () => u32s(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
    // 8021 GET_MIMI_CREATE_TIME：[u32])
    8021: () => u32s(0),
    // 2254 MASTER_GET_MASTER_INFO：[u32 hasMaster]（0 = 无师傅）
    2254: () => u32s(0),
    // 2161 GOD_GETINFO：[u32 count]
    2161: () => u32s(0),
    // 4320 SOUL_LIST_INFO：[u16 count]
    4320: () => writer().u16(0).out(),
    // 2648 INVITE_RELATION：[u32 count]
    2648: () => u32s(0),
    // 2954 MAGIC_CHANGE_LIST_INFO：[u32 count]
    2954: () => u32s(0),
    // 9902 GET_SUMMON_SHEN_TONG_DATA：[u32 count]
    9902: () => u32s(0),
    // 2052 GET_MORE_USERINFO：UserInfo.setForMoreInfo + onGetMoreInfo 尾部
    2052: (userID) => {
      normalizeExp();
      const w = writer();
      w.u32(userID);   // userID
      w.u32(ROLE_LV);  // lv（里程碑5：与 1001/2001 一致）
      w.u32(Math.floor(ROLE_EXP / 4294967296) >>> 0); // expHigh（64 位经验：exp = high<<32 | low）
      w.u32(ROLE_EXP >>> 0);                         // expLow
      w.u32(0);        // addHp
      w.u32(0);        // addMp
      w.u32(0);        // honor
      w.u32(0);        // badge
      w.u32(0);        // winNum
      w.u32(0);        // loseNum
      w.u32(0);        // maxCombo
      w.u32(0);        // titleID
      w.u16(10).u16(10).u16(10).u16(10); // strength/agility/bodyQuality/stamina
      w.u32(300);      // hp
      w.u32(300);      // mp
      w.u32(10);       // atk
      w.u32(0).u32(0).u32(0).u32(0); // crit/def/hit/dodge
      w.u32(0);        // 未使用
      w.u32(0);        // 附加 id
      w.u32(0);        // 召唤兽 roleID（0 = 无）
      w.u32(0);        // 英雄魂 roleID（0 = 无）
      return w.out();
    },
    // 2289 GET_OFFLINE_EXP：[u32 type][u32 time]; no offline accrual in this local server.
    2289: () => u32s(0, 0),
    // ---- Final pass: remaining client-sent commands. Body sizes derived from the
    // client listener read counts (tools/analyze-missing.js). Empty lists / failed joins offline. ----
    2159: () => u32s(0, 0),                       // REQUEST_ANSWER
    2173: () => Buffer.alloc(0),                  // TASK1834_INFO
    2224: () => u32s(0, 0, 0, 0, 0, 0),           // GET_ON_HOOK_INFO
    2232: () => Buffer.alloc(0),                  // TEAM_MEMBER_INFO
    2233: () => Buffer.alloc(0),                  // TEAM_MEMEBER_LEAVE
    2234: () => Buffer.alloc(0),                  // TEAM_DELETE
    2250: () => u32s(0, 0),                       // MASTER_ADD_CONNECT
    2252: () => u32s(0, 0, 0),                    // MASTER_SEND_RELATION_REWARD
    2256: () => u32s(0, 0),                       // MASTER_DISCONNECT_CONNECT
    2264: () => u32s(0),                          // STUDENT_SEND_RELATION_REWARD
    2322: () => Buffer.alloc(0),                  // SUMMON_BORNINFO
    2330: () => Buffer.concat([u32s(0, 0, 0, 0, 0), Buffer.alloc(16)]), // TEAM_FIGHT_WAIT_REQUEST
    2335: () => Buffer.alloc(0),                  // ILLEGALITY_PVP_PAY
    2401: () => Buffer.alloc(0),                  // FIGHT_LAUNCH_INVITE
    2405: () => Buffer.concat([u32s(0, 0, 0, 0, 0, 0, 0), Buffer.alloc(32)]), // FIGHT_ENTER
    2411: () => u32s(0, 0),                       // FIGHT_SELECT_USER_ENTER
    2453: () => u32s(0, 0, 0, 0, 0),              // FIGHT_DELAY_TEST_OUT
    2502: () => Buffer.alloc(0),                  // FIGHT_INVITE_ANSWER
    2711: () => u32s(0, 0),                       // TEAM_CREATE_ROOM
    2712: () => u32s(0, 0, 0, 0, 0, 0, 0),        // TEAM_JOIN_ROOM
    2715: () => Buffer.alloc(0),                  // TEAM_QUICK_JOIN
    2729: () => u32s(0, 0, 0),                    // TEAM_ROLL_ITEM
    2742: () => u32s(0, 0, 0),                    // FIGHT_ACTIVITY_EFFECT
    2830: () => u32s(0),                          // GROUP_INVITE_REQUEST
    2835: () => u32s(0, 0, 0, 0),                 // GROUP_LEAVE
    2836: () => Buffer.alloc(0),                  // GET_GROUP_INFO
    2837: () => u32s(0, 0, 0, 0, 0),              // GROUP_FIGHT_WAIT_REQUEST
    2841: () => u32s(0, 0),                       // GROUP_FIGHT_START_MATCH
    2845: () => u32s(0, 0, 0, 0, 0, 0, 0),        // SIGN_UP_GROUP_VIOLENCE
    2846: () => u32s(0, 0, 0, 0, 0, 0, 0),        // GET_GROUP_VIOLENCE_INFO
    2847: () => u32s(0, 0),                       // DISSOLVE_GROUP_VIOLENCE
    2901: () => Buffer.alloc(0),                  // INDIANAJONES_BUFF
    2913: () => u32s(0, 0),                       // GOD_GUARD_UPGRADE
    2914: () => u32s(0, 0, 0, 0, 0, 0, 0),        // GOD_GUARD_SET
    2915: () => u32s(0, 0, 0, 0, 0, 0, 0, 0),     // GOD_GUARD_GET
    2921: () => Buffer.alloc(0),                  // BAT_SWAP
    3007: () => Buffer.alloc(0),                  // PVE_SYN_HOME_INFO
    5252: () => u32s(0, 0),                       // TEAM_APPLY_IN
    5258: () => Buffer.alloc(0),                  // TEAM_ACTIVATE_SUMMON
    // ---- Commands with info classes or static-only references (not caught by send scan). ----
    2051: () => Buffer.alloc(0),                  // GET_SIM_USERINFO
    2073: () => Buffer.concat([writer().u8(0).out(), u32s(0)]), // GET_ANBASSADOR_AWARD: AmbassadorInfo
    2141: () => Buffer.alloc(0),                  // VIP_NOTICE
    2142: () => Buffer.alloc(0),                  // BECAME_YEAR_VIP
    2143: () => Buffer.alloc(0),                  // GF_CARD_NOTICE
    2153: () => Buffer.alloc(0),                  // FRIEND_REMOVE
    2154: () => Buffer.alloc(0),                  // BLACK_ADD
    2155: () => Buffer.alloc(0),                  // BLACK_REMOVE
    2157: () => u32s(0),                          // SEE_ONLINE
    2158: () => Buffer.alloc(0),                  // REQUEST_OUT
    2184: () => u32s(0, 0, 0),                    // BUY_DISCOUNT_TREASURE
    2550: () => Buffer.alloc(0),                  // HEROMEET_KING_WATCH_INFO
    2551: () => Buffer.alloc(0),                  // HEROMEET_KING_WATCH_BLOOD
    // 2613 BAG_SELLITEM: sell item -> ItemSaleInfo [coins][itemID][count].
    2613: (userID, req) => {
      let itemID = 0, count = 1;
      try { const r = reader(req); itemID = r.u32(); count = r.u32() || 1; } catch (e) {}
      const price = (getItemPrice(itemID) || 0) / 4 | 0;
      if (itemID) { removePurchasedItem(itemID, count); setCoinBalance(getCoinBalance() + price * count); }
      return u32s(getCoinBalance(), itemID, count);
    },
    2614: () => Buffer.alloc(0),                  // BAG_SELLEQUIP
    2616: () => u32s(0),                          // EQUIP_DECOMPOSE
    2617: () => u32s(0),                          // EQUIP_COMPOSE
    2628: () => u32s(0),                          // ITEMS_UPGRADE
    2636: () => u32s(0),                          // EQUIP_CHANGE_PRIVILEGE
    2639: () => u32s(0),                          // EQUIP_NEW_COMPOSE
    2666: () => Buffer.alloc(0),                  // STAGE_TOWER_REWARD
    3015: () => u32s(0),                          // SUMMON_HOME_NUM
    // 4258 PROM_CODE_CHECKOUT: ActivityExchangeAwardInfo [type][id][delCnt][addCnt].
    4258: () => u32s(0, 0, 0, 0),
  },
};

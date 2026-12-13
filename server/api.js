'use strict';
// =============================================================================
// 权威状态 HTTP API（M3）
// 服务端是唯一权威：客户端只能提交"意图"(taskId/itemId/monsterId)，金额/经验/掉落由服务端计算。
// 同源 JSON 接口（页面从 127.0.0.1:8000 加载 → API 同源，无 CORS）。
// 断线重连：HTTP 无状态，客户端重新拉 /api/state 即可恢复。
//
//   GET  /api/state?uid=N                       -> 完整状态
//   POST /api/state        {uid,roleId,name}    -> 新建/重置角色
//   GET  /api/task/sync?uid=N                   -> 任务快照
//   POST /api/task/accept  {uid,taskId}         -> 接取
//   POST /api/task/complete{uid,taskId}         -> 交付(服务端发奖)
//   POST /api/potion       {uid,itemId}         -> 用药
//   POST /api/equip        {uid,itemId}         -> 穿戴
//   POST /api/unequip      {uid,part}           -> 卸下
//   POST /api/attack       {uid}                -> 攻击伤害(服务端计算)
//   POST /api/kill         {uid,monsterId,isBoss} -> 击杀结算(钱/经验/掉落,服务端计算)
//   POST /api/item/add     {uid,itemId,count}   -> 服务端发放物品(掉落拾取/奖励)
// =============================================================================
const gs = require('./gamestate');
const te = require('./taskengine');
const combat = require('./combat');
const statcalc = require('./statcalc');
const data = require('./data');

// 服务端权威售价：优先 shopProducts 首个 store 价，否则物品价
function shopPrice(itemId) {
  const prods = (data.shopProducts && data.shopProducts.products) || [];
  for (const p of prods) {
    if (p.items && p.items[0] && p.items[0].id === itemId) {
      const st = (p.stores && p.stores[0]) || null;
      return st ? (st.price || 0) : (p.items[0].price || 0);
    }
  }
  return data.getItemPrice(itemId);
}

function json(res, code, obj) {
  const body = Buffer.from(JSON.stringify(obj), 'utf8');
  res.writeHead(code, {
    'content-type': 'application/json; charset=utf-8',
    'content-length': body.length,
    'cache-control': 'no-store',
    'access-control-allow-origin': '*',
  });
  res.end(body);
}

function readBody(req) {
  return new Promise((resolve) => {
    const chunks = [];
    req.on('data', (c) => chunks.push(c));
    req.on('end', () => {
      const s = Buffer.concat(chunks).toString('utf8').trim();
      if (!s) return resolve({});
      try { resolve(JSON.parse(s)); } catch (e) { resolve({}); }
    });
    req.on('error', () => resolve({}));
  });
}

function uidOf(v) {
  const n = Number(v);
  return Number.isFinite(n) && n > 0 ? Math.trunc(n) : 10001;
}

// 处理 /api/*；返回 true 表示已处理
async function handle(req, res, u) {
  const method = (req.method || 'GET').toUpperCase();
  const q = u.searchParams;
  let body = {};
  if (method !== 'GET') body = await readBody(req);

  const uid = uidOf(body.uid !== undefined ? body.uid : q.get('uid'));

  try {
    switch (u.pathname) {
      case '/api/state': {
        if (method === 'GET') {
          return json(res, 200, { ok: true, uid, state: gs.toObj(gs.load(uid)) }), true;
        }
        // POST：新建/重置角色（仅接受角色选择意图，金额等由服务端初始化）
        const s = gs.newState(Number(body.roleId) || 1, body.name || '');
        gs.save(uid, s);
        return json(res, 200, { ok: true, uid, state: gs.toObj(s) }), true;
      }
      case '/api/task/sync': {
        const s = gs.load(uid);
        return json(res, 200, { ok: true, uid, snapshot: te.snapshot(s) }), true;
      }
      case '/api/task/accept': {
        const s = gs.load(uid);
        const r = te.accept(s, Number(body.taskId) || 0);
        gs.save(uid, s);
        return json(res, 200, { ok: r.ok, task: r.task || null, reason: r.reason || '' }), true;
      }
      case '/api/task/complete': {
        const s = gs.load(uid);
        const r = te.complete(s, Number(body.taskId) || 0);
        gs.save(uid, s);
        return json(res, 200, {
          ok: r.ok, reason: r.reason || '', money: r.money || 0, exp: r.exp || 0,
          level: s.level, ups: r.ups || 0,
        }), true;
      }
      case '/api/potion': {
        const s = gs.load(uid);
        const iid = Number(body.itemId) || 0;
        const ok = gs.usePotion(s, iid);
        gs.save(uid, s);
        return json(res, 200, { ok, hp: Math.floor(s.hp), maxHp: Math.floor(s.maxHp), count: gs.itemCount(s, iid) }), true;
      }
      case '/api/equip': {
        const s = gs.load(uid);
        const ok = gs.equip(s, Number(body.itemId) || 0);
        gs.save(uid, s);
        return json(res, 200, { ok, atk: Math.floor(s.atk), def: Math.floor(s.def), maxHp: Math.floor(s.maxHp) }), true;
      }
      case '/api/unequip': {
        const s = gs.load(uid);
        gs.unequip(s, Number(body.part) || 0);
        gs.save(uid, s);
        return json(res, 200, { ok: true, atk: Math.floor(s.atk), def: Math.floor(s.def), maxHp: Math.floor(s.maxHp) }), true;
      }
      case '/api/attack': {
        const s = gs.load(uid);
        return json(res, 200, { ok: true, dmg: Math.floor(combat.playerDamage(s)) }), true;
      }
      case '/api/kill': {
        const s = gs.load(uid);
        const monsterId = Number(body.monsterId) || 0;
        const isBoss = !!body.isBoss;
        const def = data.getMonster(monsterId) || { id: monsterId };
        const r = combat.killRewards(s, def, isBoss);
        s.money += r.money;
        for (const id of r.drops) gs.addItem(s, id, 1);
        gs.save(uid, s);
        return json(res, 200, {
          ok: true, money: Math.floor(r.money), exp: Math.floor(r.exp), ups: r.ups,
          drops: r.drops, level: s.level, totalMoney: Math.floor(s.money),
        }), true;
      }
      case '/api/item/add': {
        const s = gs.load(uid);
        const iid = Number(body.itemId) || 0;
        const cnt = Number(body.count) || 1;
        if (!iid) return json(res, 400, { ok: false, reason: 'bad_item' }), true;
        gs.addItem(s, iid, cnt);
        gs.save(uid, s);
        return json(res, 200, { ok: true, itemId: iid, count: gs.itemCount(s, iid) }), true;
      }
      case '/api/buy': {
        const s = gs.load(uid);
        const iid = Number(body.itemId) || 0;
        const cnt = Math.max(1, Number(body.count) || 1);
        const price = shopPrice(iid);
        const total = price * cnt;
        if (!iid || s.money < total) {
          return json(res, 200, { ok: false, reason: 'no_money', money: Math.floor(s.money), price: price }), true;
        }
        s.money -= total;
        gs.addItem(s, iid, cnt);
        gs.save(uid, s);
        return json(res, 200, { ok: true, money: Math.floor(s.money), itemId: iid, count: gs.itemCount(s, iid), price: price }), true;
      }
      default:
        return json(res, 404, { ok: false, reason: 'unknown_api' }), true;
    }
  } catch (e) {
    return json(res, 500, { ok: false, reason: 'server_error', message: e.message }), true;
  }
}

module.exports = { handle };

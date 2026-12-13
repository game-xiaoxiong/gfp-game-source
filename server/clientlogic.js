'use strict';
// =============================================================================
// 自定义客户端逻辑协议（M2）
// 使用独立命令号 9101-9107（官方客户端不使用，零冲突），把
// gamestate/taskengine/statcalc 的规则暴露为协议，供重制版客户端将来接入。
// 帧体为大端序；请求为解密后的明文 body，返回 body（由 stub 包 buildResp）。
//
//   9101 TASK_ACCEPT  req[u32 taskId]                     -> [u32 ok][u32 taskId]
//   9102 TASK_COMPLETE req[u32 taskId]                    -> [u32 ok][u32 taskId][u32 money][u32 exp][u32 level][u32 ups]
//   9103 TASK_SYNC    req[]                               -> [u32 nA]+(taskId,progress)* + [u32 nD]+taskId*
//   9104 STATS        req[]                               -> [u32 money][u32 lv][u32 exp][u32 hp][u32 maxHp][u32 atk][u32 def]
//   9105 USE_POTION   req[u32 itemId]                     -> [u32 ok][u32 hp][u32 count]
//   9106 EQUIP        req[u32 itemId]                     -> [u32 ok][u32 atk][u32 def][u32 maxHp]
//   9107 UNEQUIP      req[u32 part]                       -> [u32 ok][u32 atk][u32 def][u32 maxHp]
// =============================================================================
const gp = require('./gameproto');
const gs = require('./gamestate');
const te = require('./taskengine');
const combat = require('./combat');
const data = require('./data');

function uidOf(userID) { return userID || 10001; }

const H = {
  9101: (userID, req) => {
    const uid = uidOf(userID);
    const s = gs.load(uid);
    let tid = 0; try { tid = gp.reader(req).u32(); } catch (e) {}
    const r = te.accept(s, tid);
    gs.save(uid, s);
    return gp.writer().u32(r.ok ? 1 : 0).u32(tid).out();
  },
  9102: (userID, req) => {
    const uid = uidOf(userID);
    const s = gs.load(uid);
    let tid = 0; try { tid = gp.reader(req).u32(); } catch (e) {}
    const r = te.complete(s, tid);
    gs.save(uid, s);
    return gp.writer().u32(r.ok ? 1 : 0).u32(tid)
      .u32(Math.floor(r.money || 0)).u32(Math.floor(r.exp || 0))
      .u32(s.level).u32(r.ups || 0).out();
  },
  9103: (userID) => {
    const uid = uidOf(userID);
    const s = gs.load(uid);
    const snap = te.snapshot(s);
    const w = gp.writer();
    w.u32(snap.accepted.length);
    for (const a of snap.accepted) w.u32(a.id).u32(a.progress);
    w.u32(snap.done.length);
    for (const id of snap.done) w.u32(id);
    return w.out();
  },
  9104: (userID) => {
    const uid = uidOf(userID);
    const s = gs.load(uid);
    return gp.writer()
      .u32(Math.floor(s.money)).u32(s.level).u32(Math.floor(s.exp))
      .u32(Math.floor(s.hp)).u32(Math.floor(s.maxHp))
      .u32(Math.floor(s.atk)).u32(Math.floor(s.def)).out();
  },
  9105: (userID, req) => {
    const uid = uidOf(userID);
    const s = gs.load(uid);
    let iid = 0; try { iid = gp.reader(req).u32(); } catch (e) {}
    const ok = gs.usePotion(s, iid);
    gs.save(uid, s);
    return gp.writer().u32(ok ? 1 : 0).u32(Math.floor(s.hp)).u32(gs.itemCount(s, iid)).out();
  },
  9106: (userID, req) => {
    const uid = uidOf(userID);
    const s = gs.load(uid);
    let iid = 0; try { iid = gp.reader(req).u32(); } catch (e) {}
    const ok = gs.equip(s, iid);
    gs.save(uid, s);
    return gp.writer().u32(ok ? 1 : 0).u32(Math.floor(s.atk)).u32(Math.floor(s.def)).u32(Math.floor(s.maxHp)).out();
  },
  9107: (userID, req) => {
    const uid = uidOf(userID);
    const s = gs.load(uid);
    let part = 0; try { part = gp.reader(req).u32(); } catch (e) {}
    gs.unequip(s, part);
    gs.save(uid, s);
    return gp.writer().u32(1).u32(Math.floor(s.atk)).u32(Math.floor(s.def)).u32(Math.floor(s.maxHp)).out();
  },
  // 9108 ATTACK req[] -> [u32 dmg] 玩家单次攻击伤害
  9108: (userID) => {
    const s = gs.load(uidOf(userID));
    return gp.writer().u32(Math.floor(combat.playerDamage(s))).out();
  },
  // 9109 KILL req[u32 monsterId][u32 isBoss] -> [u32 money][u32 exp][u32 ups][u32 dropCount]+itemId*
  9109: (userID, req) => {
    const uid = uidOf(userID);
    const s = gs.load(uid);
    let monsterId = 0, isBoss = 0;
    try { const r = gp.reader(req); monsterId = r.u32(); isBoss = r.u32(); } catch (e) {}
    const def = data.getMonster(monsterId) || { id: monsterId };
    const r = combat.killRewards(s, def, !!isBoss);
    s.money += r.money;
    for (const id of r.drops) gs.addItem(s, id, 1);
    gs.save(uid, s);
    const w = gp.writer();
    w.u32(Math.floor(r.money)).u32(Math.floor(r.exp)).u32(r.ups).u32(r.drops.length);
    for (const id of r.drops) w.u32(id);
    return w.out();
  },
};

module.exports = { handlers: H };

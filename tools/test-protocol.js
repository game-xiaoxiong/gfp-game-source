'use strict';
// =============================================================================
// 协议层测试（M2 验收）
// 直接驱动 clientlogic 的 9101-9107 handler（明文 body 协议），
// 验证任务链、属性下发、装备、药品在协议层的完整行为。
// 用法：node tools/test-protocol.js
// =============================================================================
const gp = require('../server/gameproto');
const gs = require('../server/gamestate');
const H = require('../server/clientlogic').handlers;

const UID = 99001; // 测试专用，避免污染真实存档
function rd(buf) { const r = gp.reader(buf); return r; }
function u32req(v) { const w = gp.writer(); w.u32(v); return w.out(); }

let pass = 0, fail = 0;
function eq(name, got, want) {
  const ok = got === want;
  console.log((ok ? '  [ OK ] ' : '  [FAIL] ') + name + ' = ' + got + (ok ? '' : ' (want ' + want + ')'));
  ok ? pass++ : fail++;
}

// 清空测试存档
try { require('fs').rmSync(gs.STATE_DIR + '/gs_' + UID + '.json'); } catch (e) {}

console.log('== 9104 STATS (initial) ==');
let r = rd(H[9104](UID));
eq('money', r.u32(), 200);
eq('level', r.u32(), 1);
eq('exp', r.u32(), 0);
eq('hp', r.u32(), 400);
eq('maxHp', r.u32(), 400);
eq('atk', r.u32(), 30);
eq('def', r.u32(), 5);

console.log('== 9101 accept 4 / 9102 complete 4 ==');
r = rd(H[9101](UID, u32req(4)));
eq('accept4 ok', r.u32(), 1);
eq('accept4 tid', r.u32(), 4);
r = rd(H[9102](UID, u32req(4)));
eq('complete4 ok', r.u32(), 1);
eq('complete4 tid', r.u32(), 4);
eq('complete4 money', r.u32(), 241);
eq('complete4 exp', r.u32(), 2000);
eq('complete4 level', r.u32(), 2);
eq('complete4 ups', r.u32(), 1);

console.log('== 9103 TASK_SYNC ==');
r = rd(H[9103](UID));
eq('sync accepted count', r.u32(), 0);
eq('sync done count', r.u32(), 1);
eq('sync done[0]', r.u32(), 4);

console.log('== 9104 STATS (after 4) ==');
r = rd(H[9104](UID));
eq('money', r.u32(), 441);
eq('level', r.u32(), 2);
eq('exp', r.u32(), 500);
eq('maxHp (Lv2 base)', r.u32() /*hp*/, 460);
eq('maxHp', r.u32(), 460);

console.log('== 6 without badge should fail, with badge succeed ==');
H[9101](UID, u32req(6));
r = rd(H[9102](UID, u32req(6)));
eq('complete6 without badge ok', r.u32(), 0);
// 模拟掉落：直接写入 gamestate
{ const s = gs.load(UID); gs.addItem(s, 1500063, 1); gs.save(UID, s); }
r = rd(H[9102](UID, u32req(6)));
eq('complete6 ok', r.u32(), 1);
eq('complete6 tid', r.u32(), 6);
eq('complete6 money', r.u32(), 600);
eq('complete6 exp', r.u32(), 3000);
eq('complete6 level', r.u32(), 3);

console.log('== 7 with amber ==');
H[9101](UID, u32req(7));
{ const s = gs.load(UID); gs.addItem(s, 100611, 1); gs.save(UID, s); }
r = rd(H[9102](UID, u32req(7)));
eq('complete7 ok', r.u32(), 1);
eq('complete7 tid', r.u32(), 7);
eq('complete7 money', r.u32(), 1206);
r = rd(H[9104](UID));
eq('final money', r.u32(), 2247);
eq('final level', r.u32(), 3);

console.log('== 9106/9107 equip/unequip ==');
// 此时 Lv3：基础 atk = 30 + (3-1)*4 = 38；木棍 100001 atk "10 12"=11 -> 49
{ const s = gs.load(UID); gs.addItem(s, 100001, 1); gs.save(UID, s); }
r = rd(H[9106](UID, u32req(100001)));
eq('equip ok', r.u32(), 1);
eq('equip atk (Lv3 38+11)', r.u32(), 49);
r = rd(H[9107](UID, u32req(4)));
eq('unequip ok', r.u32(), 1);
eq('unequip atk (Lv3 base 38)', r.u32(), 38);

console.log('== 9108 attack / 9109 kill ==');
r = rd(H[9108](UID));
const dmg = r.u32();
eq('9108 dmg in [atk, atk+5]', dmg >= 38 && dmg <= 43, true);
{ const s = gs.load(UID); s.tasksAccepted[6] = true; gs.save(UID, s); } // 开启徽章掉落
r = rd(H[9109](UID, (() => { const w = gp.writer(); w.u32(1).u32(0); return w.out(); })()));
const money = r.u32(), exp = r.u32(), ups = r.u32(), dc = r.u32();
eq('9109 money in [8,25]', money >= 8 && money <= 25, true);
eq('9109 exp=60', exp, 60);
eq('9109 dropCount <= 3', dc <= 3, true);
console.log('== 9105 potion ==');
{ const s = gs.load(UID); s.hp = 100; gs.addItem(s, 1300001, 1); gs.save(UID, s); }
r = rd(H[9105](UID, u32req(1300001)));
eq('potion ok', r.u32(), 1);
eq('potion hp', r.u32(), 250);
eq('potion remaining', r.u32(), 0);

// 清理
try { require('fs').rmSync(gs.STATE_DIR + '/gs_' + UID + '.json'); } catch (e) {}

console.log('');
if (fail === 0) {
  console.log('ALL OK: 协议层与客户端规则一致 (' + pass + ' checks)');
  process.exit(0);
} else {
  console.log('FAILED: ' + fail + ' / ' + (pass + fail) + ' checks');
  process.exit(1);
}

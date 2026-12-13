'use strict';
// =============================================================================
// 游戏规则镜像测试（M2 验收）
// 无头模拟客户端 Main.as 的 demo 任务链 4->6->7，断言最终状态与客户端规则一致。
// 用法：node tools/test-gamelogic.js
// =============================================================================
const gs = require('../server/gamestate');
const te = require('../server/taskengine');
const sc = require('../server/statcalc');
const data = require('../server/data');

let pass = 0, fail = 0;
function eq(name, got, want) {
  const ok = got === want;
  console.log((ok ? '  [ OK ] ' : '  [FAIL] ') + name + ' = ' + got + (ok ? '' : ' (want ' + want + ')'));
  ok ? pass++ : fail++;
}

console.log('== statcalc ==');
eq('expToNext(1)', sc.expToNext(1), 1500);
eq('expToNext(2)', sc.expToNext(2), 2000);
eq('expToNext(3)', sc.expToNext(3), 3500);
eq('parseRange("10 12")', sc.parseRange('10 12'), 11);

const s = gs.newState(1, '');
eq('new name', s.name, '灵猴');
eq('new level', s.level, 1);
eq('new maxHp', s.maxHp, 400);
eq('new atk', s.atk, 30);
eq('new def', s.def, 5);
eq('new money', s.money, 200);

console.log('== task chain 4->6->7 (demo) ==');
// 前置门禁
eq('canAccept(6) before 4', te.canAccept(s, 6, '10004'), false);
// 4: 接 + 交
eq('accept 4', te.accept(s, 4).ok, true);
const r4 = te.complete(s, 4);
eq('complete 4 ok', r4.ok, true);
eq('after4 money', s.money, 441);
eq('after4 level', s.level, 2);
eq('after4 exp', s.exp, 500);
eq('after4 稚菊服', gs.itemCount(s, 100580), 1);
// 6: 需要徽章
eq('canAccept(6) after 4', te.canAccept(s, 6, '10004'), true);
eq('accept 6', te.accept(s, 6).ok, true);
eq('complete 6 without badge', te.complete(s, 6).ok, false);
gs.addItem(s, 1500063, 1); // 模拟击杀猴子掉落
const r6 = te.complete(s, 6);
eq('complete 6 ok', r6.ok, true);
eq('after6 money', s.money, 1041);
eq('after6 level', s.level, 3);
eq('after6 exp', s.exp, 1500);
eq('after6 badge consumed', gs.itemCount(s, 1500063), 0);
// 7: 需要琥珀(100611), 奖励也含琥珀(100611/200611/300611/400611 give_type=1) + 琥珀之力 give_type=2
eq('canAccept(7) after 6', te.canAccept(s, 7, '10003'), true);
eq('accept 7', te.accept(s, 7).ok, true);
gs.addItem(s, 100611, 1);
const r7 = te.complete(s, 7);
eq('complete 7 ok', r7.ok, true);
eq('final money', s.money, 2247);
eq('final level', s.level, 3);
eq('final exp', s.exp, 2500);
// 任务需求消耗 1 个 100611(give_type=2)，奖励给 1 个 100611(give_type=1) -> 净变化 0，初始 1 仍在
eq('final amber (100611) count', gs.itemCount(s, 100611), 1);
// 奖励额外给了 200611/300611/400611
eq('final amber (200611) count', gs.itemCount(s, 200611), 1);
eq('final amber (300611) count', gs.itemCount(s, 300611), 1);
eq('final amber (400611) count', gs.itemCount(s, 400611), 1);

console.log('== taskengine snapshot ==');
const snap = te.snapshot(s);
eq('snapshot done count', snap.done.length, 3);
eq('snapshot accepted count', snap.accepted.length, 0);

console.log('== gamestate equip/potion ==');
const s2 = gs.newState(1, '');
gs.addItem(s2, 100001, 1); // 木棍 equipPart=4 atk "10 12"
eq('equip 100001', gs.equip(s2, 100001), true);
eq('atk after equip (30+11)', s2.atk, 41);
eq('inventory after equip', gs.itemCount(s2, 100001), 0);
gs.unequip(s2, 4);
eq('atk after unequip', s2.atk, 30);
eq('inventory after unequip', gs.itemCount(s2, 100001), 1);
// 药品（用 items_nor 中的 1300001 馒头，默认回血 150；与客户端 usePotion 一致）
s2.hp = 100;
gs.addItem(s2, 1300001, 1);
eq('usePotion 1300001', gs.usePotion(s2, 1300001), true);
eq('hp after potion (100+150)', s2.hp, 250);
eq('potion consumed', gs.itemCount(s2, 1300001), 0);
// 客户端数据限制：1303001 仅在 shopProducts，不在 items_nor，客户端亦无法"使用"——服务端保持一致
gs.addItem(s2, 1303001, 1);
eq('usePotion 1303001 (client parity: unusable)', gs.usePotion(s2, 1303001), false);

console.log('== combat / drop ==');
const cb = require('../server/combat');
eq('playerDamage rng0', cb.playerDamage({ atk: 30 }, () => 0), 30);
eq('monsterDamage atk10', cb.monsterDamage({ atk: 10 }, false), 4);
eq('monsterDamage atk10 boss', cb.monsterDamage({ atk: 10 }, true), 4.8);
eq('monsterDamage min2', cb.monsterDamage({ atk: 1 }, false), 2);
const s3 = gs.newState(1, '');
const kr = cb.killRewards(s3, { id: 1 }, false, () => 0);
eq('kill money (rng0,min)', kr.money, 8);
eq('kill exp (monster1=60)', kr.exp, 60);
eq('kill drops count (potion+potion2)', kr.drops.length, 2);
const s4 = gs.newState(1, '');
s4.tasksAccepted[7] = true;
const krB = cb.killRewards(s4, { id: 3 }, true, () => 0);
eq('boss money (8*3)', krB.money, 24);
eq('boss exp (80*3)', krB.exp, 240);
eq('boss drops count (amber+armor+potion+potion2)', krB.drops.length, 4);
eq('boss amber present', krB.drops.indexOf(100611) >= 0, true);

console.log('');
if (fail === 0) {
  console.log('ALL OK: 服务端规则与客户端一致 (' + pass + ' checks)');
  process.exit(0);
} else {
  console.log('FAILED: ' + fail + ' / ' + (pass + fail) + ' checks');
  process.exit(1);
}

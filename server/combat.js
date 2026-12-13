'use strict';
// =============================================================================
// 战斗/掉落规则镜像（M2）
// 严格镜像客户端：
//   - Monster.update：怪物近战伤害 = def.atk*0.4*(boss?1.2:1)，下限 2
//   - Main.onPlayerAttack：玩家伤害 = state.atk + floor(rand*6)
//   - Main.onMonsterKilled：金钱/经验/掉落（GameConfig 常量）
// 客户端为真理源。
// =============================================================================
const statcalc = require('./statcalc');

const CFG = {
  MONSTER_MONEY_MIN: 8,
  MONSTER_MONEY_MAX: 25,
  BOSS_MONEY_MULT: 3,
  // 掉落物品
  DROP_POTION: 1303001,
  DROP_POTION2: 1400004,
  DROP_BADGE: 1500063,
  DROP_AMBER: 100611,
  DROP_ARMOR: 100580,
  // 掉落概率（万分比 0~10000）
  DROP_POTION_ODDS: 3000,
  DROP_POTION2_ODDS: 1500,
  DROP_BADGE_ODDS: 2500,
  DROP_AMBER_ODDS: 10000,
  DROP_ARMOR_ODDS: 5000,
  // 怪物战斗数值覆盖（与 GameConfig.MONSTER_STATS 一致）
  MONSTER_STATS: {
    1: { hp: 180, atk: 10, exp: 60, speed: 110 },
    2: { hp: 160, atk: 9, exp: 55, speed: 115 },
    3: { hp: 220, atk: 14, exp: 80, speed: 105 },
    4: { hp: 200, atk: 12, exp: 70, speed: 120 },
  },
};

// 玩家单次攻击伤害（对齐 Main.onPlayerAttack）
function playerDamage(state, rng) {
  return state.atk + Math.floor((rng || Math.random)() * 6);
}

// 怪物近战伤害（对齐 Monster.update 近战分支）
function monsterDamage(def, isBoss) {
  const raw = (def.atk || 8) * 0.4 * (isBoss ? 1.2 : 1);
  return raw > 1 ? raw : 2;
}

// 掉落判定（万分比）
function rollDrop(odds, rng) {
  return (rng || Math.random)() * 10000 < odds;
}

// 击杀奖励（对齐 Main.onMonsterKilled）。rng 可注入以便测试。
// 返回 { money, exp, ups, drops:[itemId...] }
function killRewards(state, def, isBoss, rng) {
  const rand = rng || Math.random;
  const min = CFG.MONSTER_MONEY_MIN, max = CFG.MONSTER_MONEY_MAX;
  let money = min + Math.floor(rand() * (max - min + 1));
  if (isBoss) money *= CFG.BOSS_MONEY_MULT;

  let exp;
  if (def.yieldingExp > 0) exp = def.yieldingExp * (isBoss ? 3 : 1);
  else {
    const st = CFG.MONSTER_STATS[String(def.id)];
    exp = st ? st.exp : 30;
    if (isBoss) exp *= 3;
  }

  const task6 = state.tasksAccepted[6] === true && !state.tasksDone[6];
  const task7 = state.tasksAccepted[7] === true && !state.tasksDone[7];
  const drops = [];
  if (task6 && rollDrop(CFG.DROP_BADGE_ODDS, rand)) drops.push(CFG.DROP_BADGE);
  if (task7 && isBoss && rollDrop(CFG.DROP_AMBER_ODDS, rand)) drops.push(CFG.DROP_AMBER);
  if (isBoss && rollDrop(CFG.DROP_ARMOR_ODDS, rand)) drops.push(CFG.DROP_ARMOR);
  if (rollDrop(CFG.DROP_POTION_ODDS, rand)) drops.push(CFG.DROP_POTION);
  if (rollDrop(CFG.DROP_POTION2_ODDS, rand)) drops.push(CFG.DROP_POTION2);

  const ups = statcalc.addExp(state, exp);
  return { money, exp, ups, drops };
}

module.exports = { CFG, playerDamage, monsterDamage, rollDrop, killRewards };

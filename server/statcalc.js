'use strict';
// =============================================================================
// 属性/成长计算器（M2）
// 严格镜像客户端 GameConfig.as + GameState.as：
//   - expToNext(level) = 1500 + (level-1)^2 * 500
//   - 基础属性 = BASE + (level-1)*GROWTH
//   - 装备加成：atk/def 取范围均值(parseRange)，hp 取 it.hp
//   - addExp：while(exp>=expToNext) {exp-=..; level++}；升级回满血
// 客户端为真理源，本文件不得引入客户端没有的规则。
// =============================================================================
const data = require('./data');

const CFG = {
  LEVEL_EXP_BASE: 1500,
  LEVEL_EXP_GROWTH: 500,
  LEVEL_HP_GROWTH: 60,
  LEVEL_ATK_GROWTH: 4,
  LEVEL_DEF_GROWTH: 2,
  BASE_HP: 400,
  BASE_ATK: 30,
  BASE_DEF: 5,
};

// 升级到下一级所需经验（当前等级内）
function expToNext(level) {
  return CFG.LEVEL_EXP_BASE + (level - 1) * (level - 1) * CFG.LEVEL_EXP_GROWTH;
}

// "10 12" -> 11（对齐 GameConfig.parseRange）
function parseRange(s) {
  if (!s) return 0;
  const parts = String(s).split(' ');
  let sum = 0, n = 0;
  for (const p of parts) {
    if (p !== '') { sum += parseFloat(p); n++; }
  }
  return n > 0 ? Math.round(sum / n) : 0;
}

// 重算基础+装备属性（对齐 GameState.recomputeStats）
function recomputeStats(state) {
  const lv = state.level || 1;
  const baseHp = CFG.BASE_HP + (lv - 1) * CFG.LEVEL_HP_GROWTH;
  const baseAtk = CFG.BASE_ATK + (lv - 1) * CFG.LEVEL_ATK_GROWTH;
  const baseDef = CFG.BASE_DEF + (lv - 1) * CFG.LEVEL_DEF_GROWTH;
  let eqAtk = 0, eqDef = 0, eqHp = 0;
  const equips = state.equips || {};
  for (const part in equips) {
    const it = data.itemsAttire[equips[part]];
    if (!it) continue;
    eqAtk += parseRange(it.atk);
    eqDef += parseRange(it.def);
    eqHp += (it.hp > 0 ? it.hp : 0);
  }
  state.maxHp = baseHp + eqHp;
  state.atk = baseAtk + eqAtk;
  state.def = baseDef + eqDef;
  if (state.hp > state.maxHp) state.hp = state.maxHp;
}

// 加经验并处理升级；返回升级次数（对齐 GameState.addExp）
function addExp(state, amount) {
  state.exp = (state.exp || 0) + amount;
  let ups = 0;
  while (state.exp >= expToNext(state.level)) {
    state.exp -= expToNext(state.level);
    state.level++;
    ups++;
  }
  if (ups > 0) {
    recomputeStats(state);
    state.hp = state.maxHp; // 升级回满
  }
  return ups;
}

module.exports = { CFG, expToNext, parseRange, recomputeStats, addExp };

'use strict';
// =============================================================================
// 任务引擎（M2 重构）
// 数据源：shared/data/tasks.json（由 client/data 同步，单一真理源）
// 支持完整任务链：通过 nextAccept/parent 字段构建前置关系
// 任务类型识别：
//   - steps 有 get_id (stage) -> 副本击杀任务
//   - needs 有 give_type=2 (物品收集) -> 收集任务
//   - 无 steps/needs 或仅 TalkToNPC -> 对话任务
// =============================================================================
const data = require('./data');
const statcalc = require('./statcalc');

const TASKS = data.tasks; // { [taskId]: taskDef }

// 构建任务链：通过 parent.fixed + nextAccept 确定前置关系
function buildTaskChains() {
  const chains = {};
  for (const [id, t] of Object.entries(TASKS)) {
    const tid = Number(id);
    // 前置任务：parent.fixed 数组
    const prev = (t.parent && t.parent.fixed) ? t.parent.fixed.map(Number) : [];
    // 后续任务：nextAccept
    const next = t.nextAccept ? Number(t.nextAccept) : 0;
    chains[tid] = { id: tid, name: t.name, prev, next, def: t };
  }
  return chains;
}

const TASK_CHAINS = buildTaskChains();

// 获取任务定义
function getTaskDef(id) {
  return TASKS[id] || null;
}

// 判断任务类型
function getTaskType(t) {
  if (!t) return 'unknown';
  // 有 steps 且包含 stage -> 副本任务
  if (t.steps && t.steps.length > 0) {
    const s = t.steps[0];
    if (s.stage || s.get_id) return 'dungeon';
  }
  // 有 needs 收集物品 -> 收集任务
  if (t.needs && t.needs.length > 0) {
    for (const n of t.needs) {
      for (const item of n.items || []) {
        if (item.give_type === 2) return 'collect';
      }
    }
  }
  // 默认对话/其他
  return 'dialog';
}

// 获取任务关联的副本 stageId
function getTaskStage(t) {
  if (!t || !t.steps || !t.steps.length) return 0;
  const s = t.steps[0];
  return s.stage || s.get_id || 0;
}

// 获取任务需要收集的物品
function getTaskCollectItems(t) {
  const items = [];
  if (!t || !t.needs) return items;
  for (const n of t.needs) {
    for (const item of n.items || []) {
      if (item.give_type === 2 && item.give_id && item.cnt) {
        items.push({ itemId: item.give_id, count: item.cnt });
      }
    }
  }
  return items;
}

// 获取任务奖励（按角色过滤：选择 outId == roleId 的奖励组）
function getTaskRewards(t, roleId) {
  const rewards = { money: 0, exp: 0, items: [] };
  if (!t || !t.rewards) return rewards;
  // 找到匹配角色的 outId 奖励组
  const matched = t.rewards.find(r => r.outId === roleId) || t.rewards.find(r => r.outId === 1);
  if (!matched) return rewards;
  for (const item of matched.items || []) {
    if (item.give_type === 3) {
      if (item.give_id === 1) rewards.money += item.cnt || 0;      // 功夫豆
      else if (item.give_id === 2) rewards.exp += item.cnt || 0;   // 经验
    } else if (item.give_type === 1 || item.give_type === 2) {
      rewards.items.push({ itemId: item.give_id, count: item.cnt || 1 });
    }
  }
  return rewards;
}

// 前置任务是否完成
function prevDone(state, id) {
  const chain = TASK_CHAINS[id];
  if (!chain || !chain.prev.length) return true;
  return chain.prev.every(pid => state.tasksDone[pid] === true);
}

// 是否可接取
function canAccept(state, id, npcId) {
  const t = getTaskDef(id);
  if (!t) return false;
  if (state.tasksDone[id]) return false;
  if (state.tasksAccepted[id]) return false;
  // NPC 检查（startNpc 或 endNpc）
  const startNpc = String(t.startNpc || '');
  const endNpc = String(t.endNpc || '');
  const npcStr = String(npcId || '');
  if (startNpc && startNpc !== npcStr && endNpc !== npcStr) return false;
  return prevDone(state, id);
}

// 接取任务
function accept(state, id) {
  const t = getTaskDef(id);
  if (!t) return { ok: false, reason: 'no_task' };
  const type = getTaskType(t);
  state.tasksAccepted[id] = true;
  // 初始化进度
  if (type === 'collect') {
    const items = getTaskCollectItems(t);
    for (const it of items) {
      state.taskProgress[id] = state.taskProgress[id] || {};
      state.taskProgress[id][it.itemId] = 0;
    }
  }
  return { ok: true, task: { id, name: t.name, type, stage: getTaskStage(t), collectItems: getTaskCollectItems(t) } };
}

// 检查完成条件
function taskComplete(state, id) {
  const t = getTaskDef(id);
  if (!t) return false;
  const type = getTaskType(t);
  if (type === 'dialog') return true;
  if (type === 'collect') {
    const items = getTaskCollectItems(t);
    return items.every(it => (state.inventory[it.itemId] || 0) >= it.count);
  }
  if (type === 'dungeon') {
    // 副本任务：检查是否已击杀对应怪物（通过进度或物品判断）
    const items = getTaskCollectItems(t);
    if (items.length) return items.every(it => (state.inventory[it.itemId] || 0) >= it.count);
    // 无收集物品则视为对话任务
    return true;
  }
  return false;
}

// 交付任务
function complete(state, id) {
  const t = getTaskDef(id);
  if (!t) return { ok: false, reason: 'no_task' };
  if (!state.tasksAccepted[id]) return { ok: false, reason: 'not_accepted' };
  if (!taskComplete(state, id)) return { ok: false, reason: 'not_complete' };

  const rewards = getTaskRewards(t, state.roleId);
  if (rewards.money) state.money += rewards.money;
  let ups = 0;
  if (rewards.exp) ups = statcalc.addExp(state, rewards.exp);
  for (const it of rewards.items) {
    state.inventory[it.itemId] = (state.inventory[it.itemId] || 0) + it.count;
  }
  // 扣除收集物品
  const collectItems = getTaskCollectItems(t);
  for (const it of collectItems) {
    state.inventory[it.itemId] = (state.inventory[it.itemId] || 0) - it.count;
  }
  state.tasksDone[id] = true;
  delete state.tasksAccepted[id];
  delete state.taskProgress[id];

  // 返回下一任务提示
  const chain = TASK_CHAINS[id];
  let nextTask = null;
  if (chain && chain.next) {
    const nt = getTaskDef(chain.next);
    if (nt) nextTask = { id: chain.next, name: nt.name };
  }
  return { ok: true, task: { id, name: t.name }, rewards, nextTask, ups, money: rewards.money, exp: rewards.exp };
}

// 任务快照（供 TASK_SYNC /api/task/sync）
function snapshot(state) {
  const accepted = [];
  for (const [idStr, acceptedFlag] of Object.entries(state.tasksAccepted || {})) {
    if (!acceptedFlag) continue;
    const id = Number(idStr);
    if (state.tasksDone[id]) continue;
    const t = getTaskDef(id);
    const type = t ? getTaskType(t) : 'unknown';
    let progress = 0;
    if (type === 'collect') {
      const items = getTaskCollectItems(t);
      if (items.length) {
        progress = Math.min(...items.map(it => state.inventory[it.itemId] || 0));
      }
    } else if (type === 'dungeon') {
      progress = state.taskProgress[id] ? 1 : 0; // 简化：已进入副本=1
    }
    accepted.push({ id, progress, type, stage: getTaskStage(t), name: t?.name });
  }
  const done = Object.keys(state.tasksDone || {}).filter(k => state.tasksDone[k]).map(Number);
  return { accepted, done };
}

// 获取任务链信息（调试用）
function getChainInfo(id) {
  return TASK_CHAINS[id] || null;
}

module.exports = {
  TASK_CHAINS,
  getTaskDef,
  getTaskType,
  getTaskStage,
  getTaskCollectItems,
  getTaskRewards,
  prevDone,
  canAccept,
  accept,
  taskComplete,
  complete,
  snapshot,
  getChainInfo,
};
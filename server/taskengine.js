'use strict';
// =============================================================================
// 任务引擎（M2）
// 严格镜像客户端 GameConfig.TASK_CHAIN + Main.as / DialogPanel.as 的任务逻辑：
//   任务链 4 -> 6 -> 7（线性，前一个完成才解锁下一个）
//   4: dialog  10001->10004  奖励 钱241 经验2000 物品100580(稚菊服)
//   6: collect 1500063×1 (猴子1)  10004->10003  奖励 钱600 经验3000
//   7: collect 100611×1 (Boss3)  10003->10003  奖励 钱1206 经验1000
// 客户端为真理源。
// =============================================================================
const statcalc = require('./statcalc');

const TASK_CHAIN = [
  {
    id: 4, name: '寻找右奇', acceptNpc: '10001', overNpc: '10004',
    type: 'dialog', desc: '去跟右奇老师对话',
    money: 241, exp: 2000, item: { give_id: 100580, name: '稚菊服' },
  },
  {
    id: 6, name: '巴鲁的徽章', acceptNpc: '10004', overNpc: '10003',
    type: 'collect', itemId: 1500063, count: 1, monsterId: 1,
    desc: '在副本击败猴子，收集巴鲁的徽章',
    money: 600, exp: 3000,
  },
  {
    id: 7, name: '神秘宝箱', acceptNpc: '10003', overNpc: '10003',
    type: 'collect', itemId: 100611, count: 1, monsterId: 3, bossOnly: true,
    desc: '击败副本首领熊猫，获得琥珀之力',
    money: 1206, exp: 1000,
  },
];

function chainTask(id) {
  for (const t of TASK_CHAIN) if (t.id === id) return t;
  return null;
}

// 前置任务是否完成（线性：前一个 tasksDone）
function prevDone(state, id) {
  for (let i = 0; i < TASK_CHAIN.length; i++) {
    if (TASK_CHAIN[i].id === id) {
      if (i === 0) return true;
      return state.tasksDone[TASK_CHAIN[i - 1].id] === true;
    }
  }
  return true;
}

// 是否可接取（对齐 DialogPanel.showTaskOptions 的接取条件）
function canAccept(state, id, npcId) {
  const t = chainTask(id);
  if (!t) return false;
  if (state.tasksDone[id]) return false;
  if (state.tasksAccepted[id]) return false;
  if (t.acceptNpc !== npcId) return false;
  return prevDone(state, id);
}

// 接取（对齐 Main.acceptTask）
function accept(state, id) {
  const t = chainTask(id);
  if (!t) return { ok: false, reason: 'no_task' };
  state.tasksAccepted[id] = true;
  return { ok: true, task: t };
}

// 完成条件（对齐 Main.taskComplete / DialogPanel.taskComplete）
function taskComplete(state, t) {
  if (t.type === 'dialog') return true;
  if (t.type === 'collect') return (state.inventory[t.itemId] || 0) >= t.count;
  return false;
}

// 交付（对齐 Main.completeTask：发奖励 + 扣除收集物）
function complete(state, id) {
  const t = chainTask(id);
  if (!t) return { ok: false, reason: 'no_task' };
  if (!state.tasksAccepted[id]) return { ok: false, reason: 'not_accepted' };
  if (!taskComplete(state, t)) return { ok: false, reason: 'not_complete' };
  if (t.money) state.money += t.money;
  let ups = 0;
  if (t.exp) ups = statcalc.addExp(state, t.exp);
  if (t.item && t.item.give_id) {
    state.inventory[t.item.give_id] = (state.inventory[t.item.give_id] || 0) + 1;
  }
  if (t.type === 'collect') {
    state.inventory[t.itemId] = (state.inventory[t.itemId] || 0) - t.count;
  }
  state.tasksDone[id] = true;
  return { ok: true, task: t, ups, money: t.money || 0, exp: t.exp || 0 };
}

// 全量状态（供 TASK_SYNC 下发）
function snapshot(state) {
  const accepted = Object.keys(state.tasksAccepted)
    .filter((k) => state.tasksAccepted[k] && !state.tasksDone[k])
    .map((k) => {
      const t = chainTask(Number(k));
      const prog = t && t.type === 'collect' ? (state.inventory[t.itemId] || 0) : 0;
      return { id: Number(k), progress: prog };
    });
  const done = Object.keys(state.tasksDone)
    .filter((k) => state.tasksDone[k])
    .map(Number);
  return { accepted, done };
}

module.exports = {
  TASK_CHAIN,
  chainTask,
  prevDone,
  canAccept,
  accept,
  taskComplete,
  complete,
  snapshot,
};

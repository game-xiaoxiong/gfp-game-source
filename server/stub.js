'use strict';
// =============================================================================
// 《功夫派》里程碑1 · 最小登录协议桩（TCP）
// 协议（LoginSocket.as/HeadInfo.as）：
//   帧 = [uint32 pkgLen][uint16 cmdID][uint32 userID][int32 result][uint32 error][data]
//   pkgLen = 18 + data.length
// 命令（CommandIDLogin）：103=MAIN_LOGIN_IN 107=LIST_ROLE 108=CREATE_ROLE
// 里程碑1目标：103→成功(rolesNum=0) → 客户端进选人界面（空槽+创建）
// =============================================================================
const net = require('net');
const gameproto = require('./gameproto');

function u32s(...vals) {
  const b = Buffer.alloc(4 * vals.length);
  vals.forEach((v, i) => b.writeUInt32BE(v >>> 0, i * 4));
  return b;
}

function buildResp(cmdID, userID, body) {
  const data = body || Buffer.alloc(0);
  const pkgLen = 18 + data.length;
  const buf = Buffer.alloc(pkgLen);
  buf.writeUInt32BE(pkgLen, 0);
  buf.writeUInt16BE(cmdID, 4);
  buf.writeUInt32BE(userID, 6);
  buf.writeInt32BE(0, 10);   // result
  buf.writeUInt32BE(0, 14);  // error=0 成功
  data.copy(buf, 18);
  return buf;
}

// 103 成功响应：MainServerLoginInfo resultFlag=0 + session(16) + rolesNum(0)
function loginSuccessResp(userID) {
  const body = Buffer.alloc(24);
  body.writeUInt32BE(0, 0); // resultFlag=0 成功
  const session = Buffer.from('OFFLINE_SESSION_GFP!!', 'utf8'); // 16 字节
  session.copy(body, 4);
  body.writeUInt32BE(0, 20); // rolesNum = 0（空槽）
  return body;
}

// OFFLINE-PATCH(里程碑6 战斗)：战斗状态 —— 巴鲁血量（2507 伤害由玩家 2454 技能触发，非自动）
const battleState = { inFight: false, hp: 500, maxHp: 500, taskId: 522, epoch: 0, stageID: 4, monster: null };

// OFFLINE-PATCH(里程碑5)：任务状态持久化 + 离线角色等级
// completed 跨重启保留（taskstate.json）；accepted 不持久（登录时恒0，
// 避免客户端 initTask 对 accepted>0 发 2203 TASK_GET_BUF 而我们无法构造 TaskBufInfo）
const fs = require('fs');
const path = require('path');
const TASK_STATE_PATH = path.join(__dirname, 'taskstate.json');
const ROLE_STATE_PATH = path.join(__dirname, 'role.json');
// OFFLINE-PATCH(角色持久化)：CREATE_ROLE 的 type/nick 持久化；107 LIST_ROLE 与 1001 登录复用。
let roleState = null;
try {
  const savedRole = JSON.parse(fs.readFileSync(ROLE_STATE_PATH, 'utf8'));
  if (savedRole && Number.isInteger(savedRole.roleType) && savedRole.roleType >= 1 && savedRole.roleType <= 8 && typeof savedRole.nick === 'string') {
    roleState = savedRole;
  }
} catch (e) {}
function saveRoleState() {
  if (!roleState) return;
  try { fs.writeFileSync(ROLE_STATE_PATH, JSON.stringify(roleState, null, 1), 'utf8'); } catch (e) {}
}
function fitNick16(name) {
  let out = '';
  for (const ch of String(name || '小侠士')) {
    if (Buffer.byteLength(out + ch, 'utf8') > 16) break;
    out += ch;
  }
  return out || '小侠士';
}
function parseCreateRoleRequest(req) {
  // CharacterSelectPanel.getCreateCommandBody(): session[16], roleType[u32], nick[16],
  // inviteUID[u32], inviteCreateTime[u32], summonType[u32], reserved[u32], data[64], fromGameID[u32].
  if (!Buffer.isBuffer(req) || req.length < 120) return null;
  const roleType = req.readUInt32BE(16);
  const nick = fitNick16(req.toString('utf8', 20, 36).split('\0')[0]);
  if (!Number.isInteger(roleType) || roleType < 1 || roleType > 8) return null;
  return { roleType, nick };
}
function createRoleFromRequest(req) {
  const role = parseCreateRoleRequest(req);
  if (!role) return false;
  roleState = Object.assign(role, { createTime: Math.floor(Date.now() / 1000), quality: 1, changeID: 0, turnbackType: 0 });
  saveRoleState();
  log('ROLE_CREATED type=' + roleState.roleType + ' nick=' + roleState.nick + ' persisted=' + ROLE_STATE_PATH);
  return true;
}
// 里程碑5：completed 不再预置 519 —— 让 MapProcess_5 的 isAcceptable(519) 触发药师爷爷对话，
// 由玩家真实接取/交付 519，交付后 getEndExtraStep("PANEL_RookieChapterTask1Panel") 自动打开章节面板
let taskState = { lv: 5, completed: [1, 3, 202, 300] };
try {
  const s = JSON.parse(fs.readFileSync(TASK_STATE_PATH, 'utf8'));
  if (s && Array.isArray(s.completed)) taskState = Object.assign(taskState, s);
} catch (e) {}
// 自洽：accepted 里不该有已完成任务（否则 initTask 会先置 COMPLETE 再被 ALR_ACCEPT 覆盖）
if (Array.isArray(taskState.accepted)) {
  taskState.accepted = taskState.accepted.filter((t) => !taskState.completed.includes(t));
}
function saveTaskState() {
  try { fs.writeFileSync(TASK_STATE_PATH, JSON.stringify(taskState, null, 1)); } catch (e) {}
}

// OFFLINE-PATCH(真人实测-任务)：客户端嵌入的任务配置表（TasksXMLInfo zlib+AMF3）导出物，
// 用于 ① 2202 TASK_COMPLETE 下发真实奖励（cash/exp/fixed 物品）② 依据 parent.fixedArr 自动接取后继任务。
const TASK_CONFIG = (() => {
  try {
    const m = JSON.parse(fs.readFileSync(path.join(__dirname, 'task_config_map.json'), 'utf8'));
    return (m && m.tasks) ? m.tasks : {};
  } catch (e) { return {}; }
})();
function taskConf(tid) { return TASK_CONFIG[Number(tid)] || null; }
// 以 parent.fixedArr 反查后继任务（原硬编码 TASK_CHAIN 只有 519→531→522→523，523 之后主线就断了）
function taskChildren(tid) {
  const out = [];
  const id = Number(tid);
  for (const t of Object.values(TASK_CONFIG)) {
    const par = t.parent && t.parent.fixed;
    if (Array.isArray(par) && par.includes(id)) out.push(t.id);
  }
  return out;
}
// 关卡 -> 该关卡需击杀的怪物/对应任务（由任务条件 TaskXML_MonsterWanted@TOLLGATE_x 反查）
function taskForStage(stageID) {
  const sid = Number(stageID);
  for (const t of Object.values(TASK_CONFIG)) {
    for (const c of (t.conditions || [])) {
      if (c.process === 'TaskXML_MonsterWanted' && /^PVETOLLGATE_|^TOLLGATE_/.test(c.tran || '') &&
          Number(String(c.tran).split('_').pop()) === sid) {
        const m = /^(\d+),(\d+)/.exec(c.params || '');
        if (m) return { taskID: t.id, monsterID: Number(m[1]), count: Number(m[2]) };
      }
    }
  }
  return null;
}

// OFFLINE-PATCH(真人实测-副本)：客户端内嵌 TollgateXMLInfo 导出物（tools/extract-stage-config.js）
// stageID -> {name, mapId, tranPos, boss, ...}；monsters.json -> 怪物名/血量。
const STAGE_CONFIG = (() => {
  try { return JSON.parse(fs.readFileSync(path.join(__dirname, 'stage_config.json'), 'utf8')); }
  catch (e) { return {}; }
})();
const MONSTERS = (() => {
  try { return JSON.parse(fs.readFileSync(path.join(__dirname, 'monsters.json'), 'utf8')); }
  catch (e) { return {}; }
})();
// OFFLINE-PATCH(真人实测-VIP超灵侠士)：离线按年费 VIP 开通，避免 VIP 面板/入口不可用。
// VipInfo 构造（2100）：[u32 vipCode][u32 vipLevel][u32 vipDuration][u32 vipExp]，code 1/3/9 = bVip，9 = 年费。
const VIP_CODE = 9, VIP_LEVEL = 5, VIP_EXP = 0;
function vipDuration() { return Math.floor(Date.now() / 1000) + 365 * 86400; }
function vipInfoBody() {
  const w = bodyWriter();
  w.u32(VIP_CODE).u32(VIP_LEVEL).u32(vipDuration()).u32(VIP_EXP);
  return w.out();
}

function stageInfo(stageID) { return STAGE_CONFIG[Number(stageID)] || null; }
// 该关卡要生成的怪物：关卡有任务条件（TaskXML_MonsterWanted@<关卡>）时优先用任务要求的怪物，
// 否则用关卡配置 boss；两者都缺（如 902 任务本配置无 monster）时回退到任务怪物/巴鲁。
function stageMonster(stageID) {
  const s = stageInfo(stageID);
  const fromTask = taskForStage(stageID);
  const taskDone = fromTask && taskState.completed.includes(fromTask.taskID);
  let id = 0, taskID = 0;
  if (fromTask && !taskDone) {
    id = fromTask.monsterID; taskID = fromTask.taskID;
  } else if (s && s.boss) {
    id = s.boss; taskID = taskDone ? 0 : (fromTask ? fromTask.taskID : 0);
  } else if (fromTask) {
    id = fromTask.monsterID; taskID = fromTask.taskID;
  }
  if (!id) id = 13008; // 兜底：巴鲁
  const m = MONSTERS[id] || {};
  return {
    id,
    name: (m.name && m.name.charCodeAt(0) > 0x2e80) ? m.name : (s && s.name) || '怪物',
    lv: m.lv || 5,
    hp: Math.min(1000, Math.max(300, m.hp || 500)), // 离线节奏：单场最多 4 次技能命中
    taskID,
  };
}

// 107 LIST_ROLE 响应：CharacterVectorInfo 字节序
//  [u32 forbidFlag][u32 releaseTime][u32 vipCode][u32 vipExp][u32 vipLevel][u32 vipDuration][u32 len]
//  每角色：[u32 creatTime][u32 type][u32 deleteTime][u32 lastLoginTime][utf16×16 nickName]
//          [u32 level][u32 quality][u32 changeID][u32 turnbackType][u32 clothsLen][u32 fashionLen]
function listRoleResp(userID) {
  const parts = [];
  const u32 = (v) => { const b = Buffer.alloc(4); b.writeUInt32BE(v >>> 0, 0); parts.push(b); };
  u32(0); // forbidFlag
  u32(0); // releaseTime
  u32(VIP_CODE); // vipCode（9=年费超灵侠士，CharacterVectorInfo→VipInfo.readForLogin）
  u32(VIP_EXP); // vipExp
  u32(VIP_LEVEL); // vipLevel
  u32(vipDuration()); // vipDuration（到期时间戳，VipNewEntry.getDayGap 按天显示）
  u32(roleState ? 1 : 0); // len
  if (roleState) {
    u32(roleState.createTime); // creatTime
    u32(roleState.roleType); // type（真实创建时选择）
    u32(0);         // deleteTime
    u32(Math.floor(Date.now() / 1000)); // lastLoginTime
    const nick = Buffer.alloc(16); // 16B UTF-8，不足补 0
    const nm = Buffer.from(roleState.nick, 'utf8');
    nm.copy(nick, 0);
    parts.push(nick);
    u32(taskState.lv); // level（里程碑5：Lv5 满足章节1任务 roleLevel=5 的接取条件）
    u32(roleState.quality || 1); // quality
    u32(roleState.changeID || 0); // changeID
    u32(roleState.turnbackType || 0); // turnbackType
    u32(0);         // clothsLen
    u32(0);         // fashionLen
  }
  return buildResp(107, userID || 10001, Buffer.concat(parts));
}

// OFFLINE-PATCH(里程碑3)：105 COMMEND_ONLINE → PromoteServerVectorInfo
//  [u32 maxOnlineId][u32 isVIP][u32 onlineNum] + 每服 ServerInfo[u32 id][u32 usersNum][utf16 ip 16B][u16 port][u32 domainID][u32 friendsNum]
//  + [u32 friendsNum][u32…][u32 blackNum][u32…]
let STUB_PORT = 0;
function promoteServerResp(userID) {
  const parts = [];
  const u32 = (v) => { const b = Buffer.alloc(4); b.writeUInt32BE(v >>> 0, 0); parts.push(b); };
  u32(1);                // maxOnlineId
  u32(0);                // isVIP
  u32(1);                // onlineNum（单服：本地离线服）
  u32(1);                // server id
  u32(0);                // usersNum（<=5 才会被客户端选中）
  const ip = Buffer.alloc(16); Buffer.from('127.0.0.1', 'utf8').copy(ip, 0); parts.push(ip);
  const pb = Buffer.alloc(2); pb.writeUInt16BE(STUB_PORT, 0); parts.push(pb);
  u32(0);                // ServerInfo.domainID（电信）
  u32(0);                // ServerInfo.friendsNum
  u32(0);                // 外层 friendsNum（0 个好友则不读好友列表）
  u32(0);                // 外层 blackNum（0 个黑名单）
  return buildResp(105, userID || 10001, Buffer.concat(parts));
}

// OFFLINE-PATCH(真人实测-选服列表)：106 RANGE_ONLINE -> ServerVectorInfo
//  [u32 length] + length×ServerInfo[u32 id][u32 usersNum][utf8×16 ip][u16 port][u32 domainID][u32 friendsNum]
// ServerListPanel 在 105 只给 1 个服时会补发 106 拉全量列表；原桩无 handler 返回空帧，
// 客户端解析出 length=0 → “请选择服务器”列表永远为空 → 无法再次进入游戏。
// ServerVectorInfo 对 id<=50 会拆成 id*2-1 和 id*2 两条（1→1服/2服，均为低等级可进）；
// 原用 id=600 被映射成 750（751~799级服），Lv7 角色点进去进不去。改回 id=1 保证各等级都能进。
function rangeOnlineResp(userID) {
  const parts = [];
  const u32 = (v) => { const b = Buffer.alloc(4); b.writeUInt32BE(v >>> 0, 0); parts.push(b); };
  u32(1);                // length = 1
  u32(1);                // server id（ServerVectorInfo 映射为 1服/2服，低等级可进）
  u32(0);                // usersNum（未满员）
  const ip = Buffer.alloc(16); Buffer.from('127.0.0.1', 'utf8').copy(ip, 0); parts.push(ip);
  const pb = Buffer.alloc(2); pb.writeUInt16BE(STUB_PORT, 0); parts.push(pb);
  u32(0);                // domainID（电信）
  u32(0);                // friendsNum
  return buildResp(106, userID || 10001, Buffer.concat(parts));
}

// OFFLINE-PATCH(里程碑3)：1001 LOGIN_IN（游戏服登录）→ MainManager.setup 所读的最小合法体
// 顺序严格对应 MainManager.setup / UserInfo.setForLoginInfo / TasksManager.initTask /
// StageRecordInfo / SummonManager.readForActorLogin / UserInfo.setupSubCareerInfo
function bodyWriter() {
  const parts = [];
  const w = {
    u8(v) { const b = Buffer.alloc(1); b.writeUInt8(v & 0xff, 0); parts.push(b); return w; },
    u16(v) { const b = Buffer.alloc(2); b.writeUInt16BE(v & 0xffff, 0); parts.push(b); return w; },
    u32(v) { const b = Buffer.alloc(4); b.writeUInt32BE(v >>> 0, 0); parts.push(b); return w; },
    fixed(s, n) { const b = Buffer.alloc(n); Buffer.from(s, 'utf8').copy(b, 0, 0, n); parts.push(b); return w; },
    raw(buf) { parts.push(Buffer.from(buf)); return w; },
    out() { return Buffer.concat(parts); },
  };
  return w;
}

function loginGameResp(userID) {
  const w = bodyWriter();
  const now = Math.floor(Date.now() / 1000);
  w.u32(now);              // loginTimeInSecond
  // ---- UserInfo.setForLoginInfo ----
  w.u32(roleState ? roleState.createTime : now - 86400 * 30); // createTime (same persisted role as LIST_ROLE)
  w.u32(roleState ? roleState.roleType : 1); // roleType（真实创建并持久化的类型）
  w.u32(0);                // quality
  w.u32(0);                // turnBack
  w.u32(gameproto.getRideID()); // ridedID（持久化坐骑选择）
  w.fixed(roleState ? roleState.nick : '小侠士', 16); // nick（readUTFBytes(16)）
  w.u32(taskState.lv);    // lv（里程碑5：章节1任务 roleLevel=5，需 Lv≥5 才可接）
  w.u32(0);                // serverSpeed=0：客户端 UserModel.initial 会按角色类型读取 RoleXMLInfo.getSpeed，避免错误覆盖角色速度
  w.u32(0);                // turnBackOffLv
  w.u32(0);                // skillPoint
  w.u32(gameproto.getCoinBalance()); // coins（离线初始富足；2601 BAG_BUYITEM 扣减并持久化）
  w.u32(0);                // silverCoin
  w.u32(0);                // honor
  w.u32(0);                // badge
  w.u32(0);                // winNum
  w.u32(0);                // loseNum
  w.u32(0);                // maxCombo
  w.u32(0);                // huntAward
  w.u32(0);                // towerInfo
  w.u32(5);                // mapID（里程碑5：map5=一气学院，MapProcess_5 才有 1108 收尾 + 自动弹药师爷爷对话接 519）
  w.u32(300).u32(300);     // pos x,y
  w.u32(now);              // lastLoginTime
  w.u32(99);               // olToday（>=20 时不弹「在线好礼」广告面板）
  w.u32(0);                // olTime
  w.u32(0);                // battleTimeLimit
  w.u32(0);                // doubleExpTimeLeft
  w.u32(0);                // doubleExpTimeTotal
  w.u32(0);                // secretNewsLV
  w.u32(0);                // overHeadState
  w.u32(0);                // achievePoint
  w.u32(0);                // energyPoint
  w.u32(0);                // teacherPoint
  w.u32(0);                // actionPoint
  w.u32(0);                // titleID
  w.u32(0);                // allowOrForbidAddFriend
  w.u8(roleState ? (roleState.ambassadorTaskState || 0) : 0); // ambassadorTaskState（readByte）
  w.u32(0);                // fightTeamId
  w.u16(0);                // onlineAwaedCurrent
  w.u8(0);                 // expired
  for (let i = 0; i < 5; i++) { w.u32(0).u32(0); }   // items：KeyInfo.setItem（funcID, dataID）×5
  // TasksManager.initTask（里程碑5：completed/accepted 均由 taskstate.json 持久化）
  // 1=新手主线走 MONKEY 分支直接 startGame；3/202/300=天命/主线完成；
  // 522 不再伪造完成（挑战巴鲁应由玩家真实完成，CityToolBar 技能按钮已改为常解锁）
  w.u16(taskState.completed.length); // 已完成任务数
  for (const tid of taskState.completed) { w.u16(tid).u32(now); }
  // 已接任务（重启续接）：客户端会据此发 2203 TASK_GET_BUF，桩回 TaskBufInfo 列表
  const acceptedNow = (taskState.accepted || []).filter((t) => !taskState.completed.includes(t));
  w.u16(acceptedNow.length);
  for (const tid of acceptedNow) { w.u16(tid).u32(now); }
  w.u32(6);                // skills 数量（KeyManager 快捷技能栏）
  for (const sid of [100801, 100802, 100803, 100804, 100805, 100806]) {
    w.u32(sid).u32(1).u32(0);  // KeyInfo.setSkill: dataID(skillID), lv, funcID
  }
  // ---- StageRecordInfo ----
  w.u32(0);                // passedStageNum
  // ---- SummonManager.readActorSummonForLogin ----
  w.raw(gameproto.summonLoginInfo()); // selected companion(s), matching 2305 persistent roster
  // ---- UserInfo.setupSubCareerInfo ----
  w.u32(0);                // subCareer 数量
  return buildResp(1001, userID || 10001, w.out());
}

// OFFLINE-PATCH(真人实测-副本)：进入关卡 —— 记录 stageID、决定本关怪物与对应任务。
// 怪物来自客户端内嵌 TollgateXMLInfo（stage_config.json）；任务来自 TaskXML_MonsterWanted@<关卡>。
function enterStage(stageID) {
  const sid = Number(stageID) || 4;
  const mon = stageMonster(sid);
  battleState.stageID = sid;
  battleState.monster = mon;
  battleState.maxHp = mon.hp;
  battleState.hp = mon.hp;
  battleState.epoch++;
  // 任务：优先取“该关卡对应且尚未完成”的任务；否则取当前已接任务
  let tid = 0;
  if (mon.taskID && taskState.accepted && taskState.accepted.includes(mon.taskID) &&
      !taskState.completed.includes(mon.taskID)) {
    tid = mon.taskID;
  } else if (taskState.accepted && taskState.accepted.length) {
    tid = taskState.accepted[0];
  } else {
    tid = mon.taskID || 523;
  }
  battleState.taskId = tid;
  log('ENTER_STAGE stage=' + sid + ' name=' + (stageInfo(sid) ? stageInfo(sid).name : '?') +
    ' map=' + (stageInfo(sid) ? stageInfo(sid).mapId : 1) +
    ' monster=' + mon.id + '(' + mon.name + ') hp=' + mon.hp + ' taskID=' + tid);
  return sid;
}
function stageTranPos() {
  const s = stageInfo(battleState.stageID);
  return (s && s.tranPos) ? s.tranPos : [847, 573];
}

// OFFLINE-PATCH(里程碑6 战斗)：构造 FightReadyInfo（2503 FIGHT_READY 体）
// 格式见 FightReadyInfo.as：u32 mapID + u32 rolesCount + 每角色(u32 roleType,u32 userID,u32 createTime,utf16 nick(16),s16 lv,u32 countryId+1,u32 advFlag,u32 isCanChangeCloth,u32 isTurnBackVal,u8 troop,u32 taskTeamFightItemID,u32 skillsCount+skills(dataID,lv),u32 clothesCount+itemID,u32 fashionCount+itemID,u32 ogresCount+每ogre(u32 roleType,u32 skillsCount+skills)) + u32 mapOgreVecCount+每组(u32 mapId,u32 ogresCount+每ogre(u32 roleType,utf16 nick(16),u32 skillsCount+skills))
function buildFightReadyInfo(userID) {
  const w = bodyWriter();
  const now = Math.floor(Date.now() / 1000);
  const stg = stageInfo(battleState.stageID);
  const mon = battleState.monster || stageMonster(battleState.stageID);
  w.u32(stg ? stg.mapId : 1); // mapID：关卡配置的战斗地图（本地缺失时提取脚本已回退到 res/map/swf/1.swf）
  w.u32(1);                 // rolesCount = 1（自己）
  // ---- 角色（自己，与 stub.js 角色一致）----
  w.u32(roleState ? roleState.roleType : 1); // roleType
  w.u32(userID);            // userID
  w.u32(now - 86400 * 30);  // createTime
  w.fixed(roleState ? roleState.nick : '小侠士', 16); // nick
  w.u16(gameproto.getRoleGrowth().lv); // lv（s16，与 2052/2509 经验等级一致）
  w.u32(1);                 // countryId+1
  w.u32(0);                 // advFlag（isAdvanced=adv>=1, isSuperAdvc=adv>=2）
  w.u32(0);                 // isCanChangeCloth
  w.u32(0);                 // isTurnBackVal
  w.u8(0);                  // troop
  w.u32(0);                 // taskTeamFightItemID
  w.u32(6);                 // skillsCount（与 gameproto SKILLS 一致）
  for (const id of [100801, 100802, 100803, 100804, 100805, 100806]) { w.u32(id).u32(1); } // dataID, lv
  w.u32(0);                 // clothesCount
  w.u32(0);                 // fashionCount
  // ---- 该角色的敌方（ogresCount）----
  w.u32(1);                 // ogresCount = 1（本关 boss）
  w.u32(mon.id);            // boss roleType
  w.u32(0);                 // skillsCount
  // ---- mapOgreVec（按地图分组）----
  w.u32(1);                 // mapOgreVecCount = 1
  w.u32(stg ? stg.mapId : 1); // mapId
  w.u32(1);                 // ogresCount = 1（本关 boss）
  w.u32(mon.id);            // boss roleType
  w.fixed(mon.name, 16);    // nick（monsters.xml 名称）
  w.u32(0);                 // skillsCount（先占位）
  return w.out();
}

// OFFLINE-PATCH(里程碑6 战斗)：构造 STAGE_USER_LIST(2508) 体 = [u32 count] + count×UserInfo.setForStageInfo
// 字段顺序严格对应 UserInfo.setForStageInfo：
// masterID,userID,createTime,roleType,monsterID,quality,isTurnBack,isCanChangeCloth,ridedID,overHeadState,vip_type,vip,
// troop(u8),nick(16),lv,maxHp,hp,maxMp,mp,fightRage,expHigh,expLow,honor,posX,posY,direction(u8),serverSpeed,
// magicID,magicWeaponID,magicClothID,magicJewelryID,equipCount(0),fashionCount(0)
function buildStageUserList() {
  const mon = battleState.monster || stageMonster(battleState.stageID);
  const stg = stageInfo(battleState.stageID);
  const bp = (stg && stg.bossPos) || [850, 430];
  const w = bodyWriter();
  w.u32(1);                 // count = 1（本关 boss）
  // ---- 本关 boss ----
  w.u32(0);                 // masterID
  w.u32(mon.id);            // userID（战斗内唯一，用怪物 id）
  w.u32(1000);              // createTime
  w.u32(mon.id);            // roleType（怪物 id）
  w.u32(mon.id);            // monsterID
  w.u32(2);                 // quality（boss，>=1 isAdvanced）
  w.u32(0);                 // isTurnBack
  w.u32(0);                 // isCanChangeCloth
  w.u32(0);                 // ridedID
  w.u32(0);                 // overHeadState
  w.u32(0);                 // vip_type
  w.u32(0);                 // vip
  w.u8(3);                  // troop = ENEMY(3)
  w.fixed(mon.name, 16);    // nick（monsters.xml 名称）
  w.u32(mon.lv);            // lv
  w.u32(mon.hp);            // maxHp
  w.u32(mon.hp);            // hp
  w.u32(0);                 // maxMp
  w.u32(0);                 // mp
  w.u32(0);                 // fightRage
  w.u32(0);                 // expHigh
  w.u32(0);                 // expLow
  w.u32(0);                 // honor
  w.u32(bp[0]).u32(bp[1]);  // pos（boss 出生点：关卡配置的安全坐标）
  w.u8(1);                  // direction
  w.u32(0);                  // serverSpeed=0：客户端按巴鲁角色配置读取速度，不覆盖成桩侧猜测值
  w.u32(0);                 // magicID
  w.u32(0);                 // magicWeaponID
  w.u32(0);                 // magicClothID
  w.u32(0);                 // magicJewelryID
  w.u32(0);                 // equipCount = 0
  w.u32(0);                 // fashionCount = 0
  w.u16(0);                 // setForStageInfo 后每个 user 还读 1×u16（StageUserListCmdListener._loc8_）
  return w.out();
}

// OFFLINE-PATCH(里程碑6 战斗)：构造 ACTION_BRUISE(2507) 体（BruiseInfo 完整序列化）
// atkerID,skillID,skillLv(u8),hitCount(u8),breakFlag(u8),userID,roleID,decHP,decType,hp,stiffDuration,
// crit(u8),type(u8),runDuration,weaponEnchantedType,posX,posY,suppressType
function buildBruiseInfo(decHP, hp) {
  const stg = stageInfo(battleState.stageID);
  const bp = (stg && stg.bossPos) || [850, 430];
  const w = bodyWriter();
  w.u32(10001);             // atkerID = 玩家
  w.u32(100801);            // skillID
  w.u8(1);                  // skillLv
  w.u8(1);                  // hitCount
  w.u8(0);                  // breakFlag
  w.u32(battleState.monster ? battleState.monster.id : 13008); // userID = 本关 boss
  w.u32(battleState.monster ? battleState.monster.id : 13008); // roleID = 本关 boss
  w.u32(decHP);             // decHP
  w.u32(0);                 // decType
  w.u32(hp);                // hp（剩余血量）
  w.u32(0);                 // stiffDuration
  w.u8(0);                  // crit
  w.u8(0);                  // type
  w.u32(0);                 // runDuration
  w.u32(0);                 // weaponEnchantedType
  w.u32(bp[0]).u32(bp[1]);  // pos（boss 位置）
  w.u32(0);                 // suppressType
  return w.out();
}

// OFFLINE-PATCH(真人实测-boss AI)：怪物攻击玩家也是 2507 BruiseInfo，只是 atkerID/userID 反过来。
// BruiseCmdListener 收到后会 setHP(hp, atkerID) 扣血并播受击/飘字特效。
// 伤害取小值且血量设下限，避免离线玩家被打死进入复活流程。
function buildMonsterAttackInfo(playerUserID, playerHP, dmg) {
  const stg = stageInfo(battleState.stageID);
  const bp = (stg && stg.bossPos) || [850, 430];
  const mon = battleState.monster || { id: 13008 };
  const w = bodyWriter();
  w.u32(mon.id);            // atkerID = 怪物
  w.u32(0);                 // skillID（普通攻击）
  w.u8(1).u8(1).u8(0);      // skillLv, hitCount, breakFlag
  w.u32(playerUserID);      // userID = 玩家（客户端据此判定为"自己受击"）
  w.u32(mon.id);            // roleID = 怪物
  w.u32(dmg);               // decHP
  w.u32(0);                 // decType
  w.u32(playerHP);          // hp（玩家剩余血量）
  w.u32(0);                 // stiffDuration
  w.u8(0).u8(0);            // crit, type
  w.u32(0).u32(0);          // runDuration, weaponEnchantedType
  w.u32(bp[0]).u32(bp[1]);  // pos（攻击特效位置=怪物处）
  w.u32(0);                 // suppressType
  return w.out();
}

// FightAwardInfo.initData 客户端严格读取 24×u32；缺少 2512 会让 FightAwardPanel.init
// 在 info.grade 处因 null 抛错，面板按钮虽可见但 destroy() 也会因未初始化头像再次抛错。
function buildFightAwardInfo() {
  const w = bodyWriter();
  [0, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
    .forEach((v) => w.u32(v));
  return w.out();
}

function buildFightEndInfo(userID) {
  const w = bodyWriter();
  w.u32(userID || 10001).u32(0); // winner=player, reason=normal
  return w.out();
}

// OFFLINE-PATCH(真人实测-结算宝箱)：LuckyBoxPanel 点“确认”会发 2520 LUCKY_BOX_AWARD
// [u8 type][u8 index]，并等 LuckyBoxAwardInfo 响应。原桩无 handler → 空响应 → onAward
// 拿到 null 抛错，表现为“结算页面奖励不能点击”。按 LuckyBoxAwardInfo/LuckyBoxSingleInfo 构造完整体：
// [i8 boxType][i8 boxID][u16 boxCount] + boxCount×[u16 quality][i8 flag][u32 itemID][u32 count][u32 duration][u32 unique][u32 strengthen]
function buildLuckyBoxAward(req) {
  let type = 1, index = 1;
  try { const r = gameproto.reader(req); type = r.u8(); index = r.u8(); } catch (e) {}
  if (!index || index > 4) index = 1;
  const w = bodyWriter();
  w.u8(type).u8(index).u16(4); // boxType, boxID(选中的箱子), boxCount=4
  for (let i = 1; i <= 4; i++) {
    w.u16(1);                 // boxQuality
    w.u8(i === index ? 1 : 0); // getFlag：仅选中的箱子有奖；isToBag=true(flag<=1)
    w.u32(1303001);           // itemID：回血丸
    w.u32(i === index ? 3 : 0); // itemCount
    w.u32(0).u32(0).u32(0);   // duration, unique, strengthenLevel
  }
  gameproto.addPurchasedItem(1303001, 3); // 同步入背包
  log('LUCKY_BOX_AWARD type=' + type + ' index=' + index + ' -> item 1303001 x3');
  return w.out();
}

// OFFLINE-PATCH(真人实测-任务奖励)：2202 TaskCompleteInfo = [u32 taskID]
//   [u32 skillCnt] + skillCnt×u32
//   [u32 rewardCnt] + rewardCnt×(u32 type, u32 value)   type: 1=coin 2=exp 3=sp 101=远征荣耀 102=勇气勋章 其余=物品
//   [u32 equipCnt]  + equipCnt×(u32 equipID, u32 onlyID)
// 客户端 TasksManager.onCompleteTaskServer 会对每个 itemReward 调 ItemManager.addItem、
// 每个 equipReward 调 ItemManager.addEquip —— 原先全 0 导致“任务奖励材料没进背包”。
const ITEM_CAT_MAX_EQUIP = 11; // ItemManager.EQUIPCAT_MAX；catID = floor(itemID/100000)
function itemCatOf(id) { return id >= 100000 ? Math.floor(id / 100000) : 0; }
function isEquipId(id) { const c = itemCatOf(id); return c >= 1 && c <= ITEM_CAT_MAX_EQUIP; }

function taskRewardsOf(taskID) {
  const conf = taskConf(taskID);
  if (!conf) return null;
  const rewards = [];
  const equips = [];
  if (conf.cash > 0) rewards.push([1, conf.cash >>> 0]);
  if (conf.exp > 0) rewards.push([2, conf.exp >>> 0]);
  for (const f of (conf.fixed || [])) {
    if (!f || !f.id) continue;
    if (isEquipId(f.id)) equips.push(f);
    else rewards.push([f.id >>> 0, f.count >>> 0]);
  }
  return { conf, rewards, equips };
}

// 每个任务只发放一次（防止客户端重发 2202 导致重复领奖）
function grantTaskRewards(taskID, userID) {
  const r = taskRewardsOf(taskID);
  if (!r) return { rewards: [], equips: [], growth: null };
  taskState.granted = Array.isArray(taskState.granted) ? taskState.granted : [];
  const key = Number(taskID);
  if (taskState.granted.includes(key)) return { rewards: r.rewards, equips: r.equips, growth: null };
  taskState.granted.push(key);

  const { conf } = r;
  if (conf.cash > 0) gameproto.setCoinBalance(gameproto.getCoinBalance() + conf.cash);
  for (const f of (conf.fixed || [])) {
    if (!f || !f.id || isEquipId(f.id)) continue;
    if (f.id === 1) gameproto.setCoinBalance(gameproto.getCoinBalance() + f.count);
    else gameproto.addPurchasedItem(f.id, f.count);
  }
  for (const f of r.equips) gameproto.addPurchasedEquip(f.id);
  const growth = conf.exp > 0 ? gameproto.addRoleExp(conf.exp) : null;
  // 等级提升后同步 stub 侧等级（1001/107/任务门槛用），避免客户端与桩等级不一致
  if (growth && growth.lv) taskState.lv = growth.lv;
  if (conf.cash > 0 || conf.exp > 0) saveTaskState();
  log('TASK_REWARD task=' + taskID + ' cash=' + conf.cash + ' exp=' + conf.exp +
    ' items=' + JSON.stringify((conf.fixed || []).map(f => f.id + 'x' + f.count)) +
    ' growth=' + JSON.stringify(growth));
  return { rewards: r.rewards, equips: r.equips, growth };
}

// 2509 INFORM_USER_EXP -> GrowInfo：[u16 lv][u32 expHigh][u32 expLow][u32 expPlus/10]
//                          [u32 skillPoint][u32 coin][u32 silverCoin][u32 bzdValue]
function buildGrowInfo() {
  const g = gameproto.getRoleGrowth();
  const w = bodyWriter();
  w.u16(g.lv);
  w.u32(Math.floor(g.exp / 4294967296) >>> 0);
  w.u32(g.exp >>> 0);
  w.u32(0);                                  // expPlus（展示用，读取时 /10）
  w.u32(0);                                  // skillPoint
  w.u32(gameproto.getCoinBalance());         // coin
  w.u32(0);                                  // silverCoin
  w.u32(0);                                  // bzdValue
  return w.out();
}

// 2515 INFORM_USER_LV：[u32 lv][u32 skillPoint][u32 maxHp][u32 maxMp]（GrowCmdListener.onLv 读 4×u32）
function buildLvInfo() {
  const w = bodyWriter();
  w.u32(gameproto.getRoleGrowth().lv).u32(0).u32(300).u32(300);
  return w.out();
}
// 2510 INFORM_USER_HPMP -> HpMpInfo：[u32 hp][u32 hpMax][u32 mp][u32 mpMax]
function buildHpMpInfo() {
  const w = bodyWriter();
  w.u32(300).u32(300).u32(300).u32(300);
  return w.out();
}

function buildTaskCompleteInfo(taskID, userID) {
  const granted = grantTaskRewards(taskID, userID);
  const w = bodyWriter();
  w.u32(Number(taskID) >>> 0);               // taskID
  w.u32(0);                                  // skillCnt
  w.u32(granted.rewards.length);             // rewardCnt
  for (const [t, v] of granted.rewards) w.u32(t).u32(v);
  w.u32(granted.equips.length);              // equipCnt
  for (const e of granted.equips) w.u32(e.id).u32(e.count); // equipID, onlyID
  return w.out();
}

function buildMonsterDropInfo(drop) {
  const w = bodyWriter();
  w.u32(1); // ItemFallListInfo count
  w.u32(drop.onlyID).u32(drop.itemID).u32(drop.posX).u32(drop.posY);
  return w.out();
}

// OFFLINE-PATCH(真人实测)：gameproto.handlers 只作为“兜底”，必须放在 Object.assign 前面，
// 否则 gameproto 里同名的 2202/2820 等空壳会覆盖下面修复过的显式 handler（曾导致任务奖励为空）。
const gameprotoWrapped = Object.fromEntries(Object.entries(gameproto.handlers).map(
  ([k, fn]) => [k, (userID, req) => buildResp(Number(k), userID || 10001, fn(userID, req))]));
const handlers = Object.assign({}, gameprotoWrapped, {
  103: (userID) => buildResp(103, userID || 10001, loginSuccessResp(userID || 10001)),
  1001: (userID) => loginGameResp(userID),
  // 2202 TASK_COMPLETE：按客户端嵌入的任务配置下发真实奖励（cash/exp/fixed 物品/装备），
  // 并推送 2509 INFORM_USER_EXP 让客户端同步经验/金币/等级（否则升级经验会一直是负数）。
  // 升级时额外推送 2515 INFORM_USER_LV / 2510 INFORM_USER_HPMP，驱动升级特效与属性刷新。
  2202: (userID, req) => {
    const tid = readTaskId(req);
    const uid = userID || 10001;
    const beforeLv = gameproto.getRoleGrowth().lv;
    const body = buildTaskCompleteInfo(tid, uid);
    const afterLv = gameproto.getRoleGrowth().lv;
    const push = [buildResp(2509, uid, buildGrowInfo())];
    if (afterLv > beforeLv) {
      push.push(buildResp(2515, uid, buildLvInfo()));
      push.push(buildResp(2510, uid, buildHpMpInfo()));
      log('LEVEL_UP ' + beforeLv + ' -> ' + afterLv);
    }
    return { __resp: buildResp(2202, uid, body), __push: push };
  },
  // 2100 VIP_INFO -> VipInfo[u32 vipCode][u32 vipLevel][u32 vipDuration][u32 vipExp]；
  // vipCode 1/3/9 = 是 VIP（9 = 年费）。离线默认开通超灵侠士，避免 VIP 面板/入口不可用。
  2100: (userID) => buildResp(2100, userID || 10001, vipInfoBody()),
  // 2520 LUCKY_BOX_AWARD：结算宝箱领取（修复“结算页奖励不能点击”）
  2520: (userID, req) => buildResp(2520, userID || 10001, buildLuckyBoxAward(req)),
  // 2921 BAT_SWAP：银票功夫豆兑换（SilverTicketExchangePanel）。
  // 请求 [u32 batSwapID][u32 count]：667=功夫豆→银票（每张 1050 万豆，得 1 张银票物品 1500586），
  // 666=银票→功夫豆（每张银票得 1000 万豆）。原桩空响应→服务端不扣豆不加票→“无法兑换”。
  // 客户端对 2921 响应体不解析，关键是服务端真实变更并推 2509(刷豆)/2605(刷背包银票)。
  2921: (userID, req) => {
    const uid = userID || 10001;
    let id = 0, count = 1;
    try { const r = gameproto.reader(req); id = r.u32(); count = r.u32(); } catch (e) {}
    if (!count || count > 100) count = 1;
    if (id === 667) {
      const cost = count * 1050 * 10000;
      if (gameproto.getCoinBalance() >= cost) {
        gameproto.setCoinBalance(gameproto.getCoinBalance() - cost);
        gameproto.addPurchasedItem(1500586, count);
        log('BAT_SWAP dou->ticket count=' + count + ' cost=' + cost + ' coins=' + gameproto.getCoinBalance());
      } else { log('BAT_SWAP dou->ticket FAIL insufficient coins=' + gameproto.getCoinBalance() + ' need=' + cost); }
    } else if (id === 666) {
      if (gameproto.getItemCount(1500586) >= count) {
        gameproto.removePurchasedItem(1500586, count);
        gameproto.setCoinBalance(gameproto.getCoinBalance() + count * 1000 * 10000);
        log('BAT_SWAP ticket->dou count=' + count + ' coins=' + gameproto.getCoinBalance());
      } else { log('BAT_SWAP ticket->dou FAIL insufficient tickets=' + gameproto.getItemCount(1500586)); }
    }
    return {
      __resp: buildResp(2921, uid, Buffer.alloc(0)),
      __push: [buildResp(2509, uid, buildGrowInfo()), buildResp(2605, uid, gameproto.handlers[2605](uid))],
    };
  },
  // 2820 HONOR_LIST：GloryCmdListener.onCompletedHonorList 读 [u32 userID][u32 createTime][u32 count]。
  // 必须回显请求里的 userID/createTime（否则与本角色不符会多读 1×u32 → EOF 报错弹窗）；
  // HONOR_PERCENT(2843) 由 GloryManager.getNewChengJiuPoint 在发 2820 后监听，桩侧一并返回。
  2820: (userID, req) => {
    let uid = userID || 10001, ct = roleState ? roleState.createTime : 1000;
    try { const r = gameproto.reader(req); uid = r.u32() || uid; ct = r.u32() || ct; } catch (e) {}
    return {
      __resp: buildResp(2820, uid, u32s(uid, ct, 0)), // count=0：离线不预置成就
      __push: [buildResp(2843, uid, u32s(0))],       // newChengJiuPoint = 0
    };
  },
  // 2630 ACTIVITY_EXCHANGE_TIMES：readForLogin = [u32 count]，count=0
  2630: (userID) => buildResp(2630, userID || 10001, Buffer.from([0, 0, 0, 0])),
  105: (userID) => promoteServerResp(userID),
  // 106 RANGE_ONLINE：选服面板拉取全量服务器列表（ServerVectorInfo）
  106: (userID) => rangeOnlineResp(userID),
  107: (userID) => listRoleResp(userID),
  // 108 CREATE_ROLE：解析客户端真实请求，保存所选角色类型/昵称；107 从 role.json 返回。
  108: (userID, req) => {
    const ok = createRoleFromRequest(req);
    const result = Buffer.alloc(4);
    result.writeInt32BE(ok ? 0 : 1, 0);
    return buildResp(108, userID || 10001, result);
  },
  // 110 DEL_ROLE_TEMP / 111 DEL_ROLE_FOREVER: delete role -> clear role.json, reset task progress.
  110: (userID) => {
    roleState = null;
    try { fs.unlinkSync(ROLE_STATE_PATH); } catch (e) {}
    taskState = { lv: 5, completed: [1, 3, 202, 300], accepted: [] };
    saveTaskState();
    log('ROLE_DELETED -> role.json removed, taskstate reset');
    return buildResp(110, userID || 10001, u32s(0));
  },
  111: (userID) => {
    roleState = null;
    try { fs.unlinkSync(ROLE_STATE_PATH); } catch (e) {}
    taskState = { lv: 5, completed: [1, 3, 202, 300], accepted: [] };
    saveTaskState();
    log('ROLE_DELETED_FOREVER -> role.json removed, taskstate reset');
    return buildResp(111, userID || 10001, u32s(0));
  },
  // 2061 CHANGE_NICK：[utf8×16] -> NicknameChangeInfo(userID,createTime,nick16).
  2061: (userID, req) => {
    const nick = fitNick16(req ? req.toString('utf8', 0, Math.min(16, req.length)).split('\0')[0] : '');
    if (roleState) { roleState.nick = nick; saveRoleState(); }
    const w = bodyWriter();
    w.u32(userID || 10001).u32(roleState ? roleState.createTime : Math.floor(Date.now() / 1000)).fixed(nick, 16);
    return buildResp(2061, userID || 10001, w.out());
  },
  // 2072 SET_ANBASSADOR_STATE：[u8 state] -> [u8 state].
  2072: (userID, req) => {
    let state = 0;
    try { state = req && req.length ? req.readUInt8(0) : 0; } catch (e) {}
    if (roleState) { roleState.ambassadorTaskState = state; saveRoleState(); }
    return buildResp(2072, userID || 10001, Buffer.from([state & 0xff]));
  },
  // ---- OFFLINE-PATCH(里程碑6 战斗)：试炼之路 TOLLGATE_4 PvE ----
  // 2406 STAGE_ENTRY：PveEntry.onEntryStage 读 1×u32 → 响应 u32；随后推送 2503 FIGHT_READY(FightReadyInfo)
  // OFFLINE-PATCH(真人实测-副本)：stageID 不再写死 4 —— 读客户端请求（stageID,diff,type,tollgateArgs,...），
  // 按 stage_config.json 决定战斗地图与怪物（如 902 → 灭昆 13021，任务 523 需要）。
  2406: (userID, req) => {
    let stageID = 4;
    try { stageID = gameproto.reader(req).u32() || 4; } catch (e) {}
    stageID = enterStage(stageID);
    const w = bodyWriter(); w.u32(stageID);
    return { __resp: buildResp(2406, userID || 10001, w.out()), __push: [buildResp(2503, userID || 10001, buildFightReadyInfo(userID || 10001))] };
  },
  // 2407 STAGE_AFRESH：客户端会本地重载关卡，并再次发 2404；此命令只需确认成功。
  2407: (userID) => buildResp(2407, userID || 10001, Buffer.alloc(0)),
  // 2410 STAGE_JUMP：回目标 stageID 并发送 FightReadyInfo，与 2406 入口保持相同协议链。
  2410: (userID, req) => {
    let stageID = 4;
    try { stageID = gameproto.reader(req).u32() || 4; } catch (e) {}
    stageID = enterStage(stageID);
    const w = bodyWriter(); w.u32(stageID);
    return { __resp: buildResp(2410, userID || 10001, w.out()), __push: [buildResp(2503, userID || 10001, buildFightReadyInfo(userID || 10001))] };
  },
  // 2402 FIGHT_CANCEL / 2408 FIGHT_LOADING_SEND：单人无对端可取消/同步加载进度。
  2402: (userID) => buildResp(2402, userID || 10001, Buffer.alloc(0)),
  2408: (userID) => buildResp(2408, userID || 10001, Buffer.alloc(0)),
  // 2404 FIGHT_READY_COMPLETE：FightEntry.onReadyComplete 读 [u32 count]+count×(u32,u32) → 返回 count=0
  // 里程碑6：2404 是"地图加载完成"通知，随后服务器**推送** 2455 STAGE_CHANGE_MAP(进图坐标) + 2504 FIGHT_BEGIN + 2508 STAGE_USER_LIST(怪物)
  2404: (userID) => {
    const w = bodyWriter(); w.u32(0); // count=0（无战斗消耗）
    const tp = stageTranPos();
    const sw = bodyWriter(); sw.u32(tp[0]).u32(tp[1]).u8(2); // 进图坐标 tranPos + dir=2
    return {
      __resp: buildResp(2404, userID || 10001, w.out()),
      __push: [
        buildResp(2455, userID || 10001, sw.out()),
        buildResp(2504, userID || 10001, Buffer.alloc(0)), // FIGHT_BEGIN
        buildResp(2508, userID || 10001, buildStageUserList()) // STAGE_USER_LIST（巴鲁）
      ]
    };
  },
  // 2455 STAGE_CHANGE_MAP：保留原请求-响应（若客户端 _firstEntry 时主动发，回坐标；已由 2404 推送覆盖）
  2455: (userID) => {
    const tp = stageTranPos();
    const w = bodyWriter(); w.u32(tp[0]).u32(tp[1]).u8(2);
    return buildResp(2455, userID || 10001, w.out());
  },
  // OFFLINE-PATCH(协议差异)：2454 ACTION_SKILL。仅真实技能命令造成伤害；移动/站立不再伪装成攻击。
  2454: (userID, req) => {
    let skillID = 100801, skillLv = 1, target = 0;
    try {
      const r = gameproto.reader(req);
      skillID = r.u32(); skillLv = r.u32(); target = r.u32();
      r.u32(); r.u32(); r.u32(); // param4/serverTime/serverMs
    } catch (e) {}
    const result = applyBattleDamage(userID || 10001, 250, skillID, target);
    log('ACTION_SKILL 2454 skill=' + skillID + ' lv=' + skillLv + ' hp=' + battleState.hp);
    return { __resp: buildResp(2454, userID || 10001, Buffer.alloc(0)), __push: result.push, __later: result.later };
  },
  // 2456 STAGE_QUIT：退出时清理服务端战斗态；FightAwardPanel 的按钮自己销毁 UI。
  2456: (userID, req) => {
    battleState.inFight = false;
    battleState.hp = battleState.maxHp;
    battleState.epoch++;
    const body = gameproto.handlers[2456](userID, req);
    return buildResp(2456, userID || 10001, body);
  },
});

// OFFLINE-PATCH(里程碑5)：任务接取/完成状态持久化（2201/2211 接、2202/2268 完成、2206 放弃）
function readTaskId(req) {
  try { return req && req.length >= 4 ? req.readUInt32BE(0) >>> 0 : 0; } catch (e) { return 0; }
}
function wrapTaskCmd(cmd, mutate) {
  const base = handlers[cmd];
  if (base) handlers[cmd] = (userID, req) => { mutate(readTaskId(req)); return base(userID, req); };
}
wrapTaskCmd(2201, (tid) => {
  if (tid && !taskState.completed.includes(tid) && !taskState.accepted?.includes(tid)) {
    (taskState.accepted = taskState.accepted || []).push(tid);
    saveTaskState();
  }
});
wrapTaskCmd(2211, (tid) => {
  if (tid && !taskState.completed.includes(tid)) {
    (taskState.accepted = taskState.accepted || []).push(tid);
    saveTaskState();
  }
});
// OFFLINE-PATCH(真人实测-任务链)：原硬编码 TASK_CHAIN 只有 519→531→522→523，523 之后主线就断了。
// 现改为从完整任务配置的 parent.fixedArr 反查子任务，且只自动接“等级已够”的子任务。
// 新手引导链末端 523 是叶子（配置无子任务），用 MAINLINE_NEXT 显式接到真正的主线任务 8
// （武圣爷爷的草药，5级主线树的下一环），之后 8→9→15 由 parent 链自动续接。
const MAINLINE_NEXT = { 523: 8 };
function taskNextOf(tid) {
  const lv = gameproto.getRoleGrowth().lv;
  // OFFLINE-PATCH(真人实测-任务链断裂)：任务配置里真正的续接指针是 nextAccept，而不是 parent.fixed。
  // 旧逻辑只按 parent.fixed 反查子任务，当子任务恰好“提前完成”（如 8 在 6/350 之前就被完成）时，
  // 350 完成 -> 唯一子任务 8 已完成 -> 过滤后为空 -> 主线断链（玩家卡在“完成一个任务后无法继续”）。
  // 现改为：优先沿 nextAccept 链向后走，跳过所有“已完成”的环节，取第一个未完成且等级够的任务；
  // 若该任务本身没有 nextAccept，再退回 parent.fixed 反查 + MAINLINE_NEXT 兜底。
  const out = [];
  const seen = new Set();
  const pushIfOk = (child) => {
    if (!child || seen.has(child) || taskState.completed.includes(child)) return;
    seen.add(child);
    const conf = taskConf(child);
    // 任务完成时经验在 handler 里才结算，mutate 阶段等级还是旧值；放宽到 lv+2，避免刚升级时误过滤。
    if (conf && (!conf.roleLevel || conf.roleLevel <= lv + 2)) out.push(child);
  };
  // 1) 沿 nextAccept 链向后跳，跳过已完成任务，直到找到第一个未完成的
  let cur = tid;
  const guard = new Set();
  while (cur && taskConf(cur) && !guard.has(cur)) {
    guard.add(cur);
    const nx = taskConf(cur).nextAccept;
    if (!nx) break;
    if (!taskState.completed.includes(nx)) { pushIfOk(nx); break; }
    cur = nx; // nx 已完成，继续沿它的 nextAccept 向后走
  }
  // 2) 若 nextAccept 链没产出，退回 parent.fixed 反查子任务
  if (!out.length) for (const child of taskChildren(tid)) pushIfOk(child);
  // 3) 最后用 MAINLINE_NEXT 显式兜底（新手引导末端 523 -> 主线 8）；
  //    若 8 已完成，继续沿 8 的 nextAccept 向后跳（8->9...），避免又卡在“已完成子任务”。
  if (!out.length && MAINLINE_NEXT[tid]) {
    let m = MAINLINE_NEXT[tid];
    const g2 = new Set();
    while (m && taskConf(m) && !g2.has(m)) {
      g2.add(m);
      if (!taskState.completed.includes(m)) { pushIfOk(m); break; }
      m = taskConf(m).nextAccept;
    }
  }
  return out;
}

function markTaskCompleted(tid, source) {
  if (!tid) return;
  taskState.accepted = (taskState.accepted || []).filter((t) => t !== tid);
  if (!taskState.completed.includes(tid)) taskState.completed.push(tid);
  for (const child of taskNextOf(tid)) {
    if (!taskState.completed.includes(child) && !taskState.accepted.includes(child)) taskState.accepted.push(child);
  }
  saveTaskState();
  log('TASK ' + tid + ' completed by ' + source + ' -> ' + JSON.stringify(taskState));
}

// OFFLINE-PATCH(真人实测-任务链自愈)：启动时若没有任何“进行中”任务（例如旧存档里 350 完成时
// 子任务 8 已提前完成，导致 350→8 死路、accepted 为空），从最近完成的任务沿 nextAccept 链
// 跳过已完成环节，自动接上第一个未完成的下一环，避免玩家卡在“完成一个任务后无法继续”。
(function healTaskChain() {
  const acc = (taskState.accepted || []).filter((t) => !taskState.completed.includes(t));
  if (acc.length) return;
  for (let i = taskState.completed.length - 1; i >= 0; i--) {
    const tid = taskState.completed[i];
    const next = taskNextOf(tid).filter((t) => !taskState.completed.includes(t) && !(taskState.accepted || []).includes(t));
    if (next.length) {
      taskState.accepted = (taskState.accepted || []).concat(next);
      saveTaskState();
      log('HEAL task chain: after ' + tid + ' -> accepted ' + JSON.stringify(next));
      return;
    }
  }
})();

function applyBattleDamage(userID, requestedDamage, skillID, targetID) {
  const push = [];
  const later = [];
  if (!battleState.inFight || battleState.hp <= 0) return { push, later };

  const damage = Math.min(battleState.hp, Math.max(1, requestedDamage));
  battleState.hp -= damage;
  push.push(buildResp(2507, userID, buildBruiseInfo(damage, battleState.hp)));
  log('ACTION_BRUISE sourceSkill=' + skillID + ' target=' + targetID + ' damage=' + damage + ' hp=' + battleState.hp);

  if (battleState.hp === 0) {
    battleState.inFight = false;
    const tid = battleState.taskId;
    battleState.epoch++;
    // 必须先送完整 2512 FightAwardInfo，再送 2505；客户端胜利回调随后会初始化结算模块。
    push.push(buildResp(2512, userID, buildFightAwardInfo()));
    // 巴鲁掉落一份可拾取回血丸；2511 MONSTER_DROP 创建客户端 ItemDropModel，2457 才能回收入包。
    const drop = gameproto.spawnItemDrop(1303001, 1, 850, 430);
    push.push(buildResp(2511, userID, buildMonsterDropInfo(drop)));
    push.push(buildResp(2505, userID, buildFightEndInfo(userID)));
    markTaskCompleted(tid, 'battle kill');
    later.push({
      ms: 800,
      frame: buildResp(2202, userID, buildTaskCompleteInfo(tid)),
    });
  }
  return { push, later };
}

for (const cmd of [2202, 2268]) {
  wrapTaskCmd(cmd, (tid) => {
    if (tid) {
      if (taskState.accepted) taskState.accepted = taskState.accepted.filter((t) => t !== tid);
      if (!taskState.completed.includes(tid)) taskState.completed.push(tid);
      // 自动接取父任务完成后的子任务（按 parent.fixedArr 自动续链）
      for (const child of taskNextOf(tid)) {
        if (!taskState.completed.includes(child) && !taskState.accepted?.includes(child)) {
          (taskState.accepted = taskState.accepted || []).push(child);
        }
      }
      saveTaskState();
    }
  });
}
wrapTaskCmd(2206, (tid) => {
  if (taskState.accepted) taskState.accepted = taskState.accepted.filter((t) => t !== tid);
  saveTaskState();
});

// OFFLINE-PATCH(里程碑5)：2203 TASK_GET_BUF —— 为 initTask 下发的已接任务回 TaskBufInfo 列表。
// TaskBufInfoList = [u32 count] + count × TaskBufInfo[u32 taskId][20B serverBuf][40B clientBuf]
// 零值 buf = 各条件未完成；客户端 taskSetup 会按条件类型自行推进（autoExec 条件会自动执行）
handlers[2203] = (userID, req) => {
  const acc = (taskState.accepted || []).filter((t) => !taskState.completed.includes(t));
  const parts = [];
  const u32 = (v) => { const b = Buffer.alloc(4); b.writeUInt32BE(v >>> 0, 0); parts.push(b); };
  u32(acc.length);
  for (const tid of acc) {
    u32(tid);
    parts.push(Buffer.alloc(20)); // serverBuf
    parts.push(Buffer.alloc(40)); // clientBuf
  }
  log('2203 TASK_GET_BUF -> ' + acc.length + ' buf [' + acc.join(',') + ']');
  return buildResp(2203, userID || 10001, Buffer.concat(parts));
};

// M2：合并自定义客户端逻辑协议（9101-9107，独立命名空间，官方客户端不使用，零冲突）。
// body 返回型 handler 统一包成 buildResp 帧。
Object.assign(handlers, Object.fromEntries(
  Object.entries(require('./clientlogic').handlers).map(
    ([k, fn]) => [Number(k), (userID, req) => buildResp(Number(k), userID || 10001, fn(userID, req))])));



// OFFLINE-PATCH(里程碑3)：游戏服 socket 对入站包做 MessageEncrypt.decrypt（SocketImplGFP.outputCommand）。
// MDecrypt 逆过程：E 长 = P 长 + 1；B1[j] = P[j] ^ key(j)；E[k] = ((B1[k]&7)<<5) | ((B1[k-1]>>3)&0x1F)
// key(j)：25 字节 'taomee_konfu_rock77#!%&~\0'，周期 26，r=j%26，r==25 时取 key[0]
const GAME_KEY = Buffer.from('taomee_konfu_rock77#!%&~\0', 'latin1');
function gameEncrypt(P) {
  const L = P.length;
  const B1 = Buffer.alloc(L);
  for (let j = 0; j < L; j++) {
    const r = j % 26;
    const k = r < 25 ? GAME_KEY[r] : GAME_KEY[0];
    B1[j] = P[j] ^ k;
  }
  const E = Buffer.alloc(L + 1);
  for (let k = 0; k <= L; k++) {
    const top = k < L ? (B1[k] & 7) << 5 : 0;
    const low = k >= 1 ? (B1[k - 1] >> 3) & 0x1f : 0;
    E[k] = top | low;
  }
  return E;
}
// 把已构造的帧（18B 头 + 明文体）改成游戏服加密帧
function toGameFrame(resp) {
  if (resp.length <= 18) return resp;
  const enc = gameEncrypt(resp.slice(18));
  const head = Buffer.from(resp.slice(0, 18));
  head.writeUInt32BE(18 + enc.length, 0);
  return Buffer.concat([head, enc]);
}

function handleSocket(sock) {
  let buf = Buffer.alloc(0);
  let monsterAtkTimer = null;   // 怪物 AI：定时推怪物攻击包（2507 反向）
  let playerHP = 300;           // 桩侧跟踪玩家血量（下限保护，不让玩家死亡）
  const stopMonsterAI = () => { if (monsterAtkTimer) { clearInterval(monsterAtkTimer); monsterAtkTimer = null; } };
  const addr = sock.remoteAddress + ':' + sock.remotePort;
  log('CONNECT ' + addr);
  const send = (frame) => sock.write(sock.game ? toGameFrame(frame) : frame);
  // OFFLINE-PATCH(里程碑6 战斗)：延时推送（用于模拟玩家攻击→巴鲁死亡→战斗胜利）
  const pushLater = (ms, frame, after) => {
    if (sock.destroyed) return;
    setTimeout(() => {
      if (!sock.destroyed) {
        log('S>L cmd=' + frame.readUInt16BE(4) + ' len=' + frame.length + (sock.game ? ' (game-enc)' : ''));
        send(frame);
        if (after) after();
      }
    }, ms);
  };
  sock.on('data', (chunk) => {
    buf = Buffer.concat([buf, chunk]);
    // OFFLINE-PATCH: Flash 套接字安全握手 —— 响应 <policy-file-request/>
    if (buf.toString('utf8', 0, 22).startsWith('<policy-file-request/>')) {
      const policy = '<?xml version="1.0"?><cross-domain-policy><allow-access-from domain="*" to-ports="*"/></cross-domain-policy>\0';
      log('POLICY respond to <policy-file-request/>');
      sock.write(Buffer.from(policy, 'utf8'));
      buf = Buffer.alloc(0);
      return;
    }
    while (buf.length >= 4) {
      const pkgLen = buf.readUInt32BE(0);
      if (pkgLen < 18 || pkgLen > 8388608) { log('BAD pkgLen=' + pkgLen); buf = Buffer.alloc(0); sock.destroy(); return; }
      if (buf.length < pkgLen) break;
      const cmdID = buf.readUInt16BE(4);
      const userID = buf.readUInt32BE(6);
      const result = buf.readInt32BE(10);
      const error = buf.readUInt32BE(14);
      const body = buf.slice(18, pkgLen);
      const plain = sock.game ? gameproto.gameDecrypt(body) : body;
      log('C>S cmd=' + cmdID + ' userID=' + userID + ' result=' + result + ' error=' + error + ' bodyLen=' + body.length + (body.length ? ' phex=' + plain.toString('hex') : ''));
      if (cmdID === 1001) sock.game = true; // 游戏服连接：此后响应一律加密
      if (cmdID === 2404) {
        // 进图完成：只初始化战斗，不再定时伪造受击/胜利。
        // 伤害必须来自 2454 ACTION_SKILL；结算前由 applyBattleDamage 推完整 2512/2505。
        battleState.inFight = true;
        battleState.hp = battleState.maxHp;
        battleState.epoch++;
        // taskId 已在 enterStage(2406/2410) 按关卡对应的任务条件确定（如 902 → 523 灭昆）。
        log('FIGHT_BEGIN stage=' + battleState.stageID + ' taskID=' + battleState.taskId +
          ' monster=' + (battleState.monster ? battleState.monster.id : 0) +
          ' hp=' + battleState.hp + ' epoch=' + battleState.epoch);
        // 怪物 AI：客户端 FightOgreManager.updatePathArr 是空的，怪物不会主动行动。
        // 桩侧每 2.6s 推一次怪物攻击包（2507 反向：atkerID=怪物 / userID=玩家），
        // 让玩家能看到受击飘字与血条变化；玩家死亡或退出战斗时自动停止。
        stopMonsterAI();
        playerHP = 300;
        const atkUserID = userID || 10001;
        monsterAtkTimer = setInterval(() => {
          if (sock.destroyed || !battleState.inFight) { stopMonsterAI(); return; }
          const dmg = 3 + Math.floor(Math.random() * 4); // 3~6，轻量
          playerHP = Math.max(60, playerHP - dmg);
          const frame = buildResp(2507, atkUserID, buildMonsterAttackInfo(atkUserID, playerHP, dmg));
          log('MONSTER_ATK stage=' + battleState.stageID + ' dmg=' + dmg + ' playerHP=' + playerHP);
          send(frame);
        }, 2600);
      }
      if (cmdID === 2456) stopMonsterAI();
      const h = handlers[cmdID];
      if (h) {
        const resp = h(userID, plain);
        // OFFLINE-PATCH(里程碑6 战斗)：handler 可返回 {__resp, __push:[帧...]} 以主动推送（如 FIGHT_READY/FIGHT_BEGIN）
        if (resp && resp.__resp) {
          log('S>C cmd=' + cmdID + ' len=' + resp.__resp.length + (sock.game ? ' (game-enc)' : '') + ' push=' + (resp.__push ? resp.__push.length : 0));
          send(resp.__resp);
          if (resp.__push) for (const pf of resp.__push) { log('S>P cmd=' + pf.readUInt16BE(4) + ' len=' + pf.length + (sock.game ? ' (game-enc)' : '')); send(pf); }
          if (resp.__later) for (const item of resp.__later) pushLater(item.ms, item.frame, item.after);
        } else {
          log('S>C cmd=' + cmdID + ' len=' + resp.length + (sock.game ? ' (game-enc)' : ''));
          send(resp);
        }
      } else {
        // 未知命令：回空成功帧，避免客户端卡死；记录供后续补协议
        log('UNHANDLED cmd=' + cmdID + ' -> empty');
        send(buildResp(cmdID, userID, Buffer.alloc(0)));
      }
      buf = buf.slice(pkgLen);
    }
  });
  sock.on('close', () => { stopMonsterAI(); log('CLOSE ' + addr); });
  sock.on('error', (e) => log('ERR ' + addr + ' ' + e.message));
}

function log(m) {
  const line = '[' + new Date().toISOString() + '] ' + m;
  process.stdout.write(line + '\n');
  try { require('fs').appendFileSync(require('path').join(__dirname, 'stub.log'), line + '\n'); } catch (e) {}
}

function startStub(port) {
  return new Promise((resolve) => {
    const srv = net.createServer(handleSocket);
    srv.listen(port, '127.0.0.1', () => {
      const p = srv.address().port;
      STUB_PORT = p;
      log('gfp TCP stub listening 127.0.0.1:' + p);
      resolve({ server: srv, port: p });
    });
  });
}

if (require.main === module) {
  startStub(0).then((stub) => {
    process.stdout.write('STUBPORT=' + stub.port + '\n');
  });
} else {
  module.exports = { startStub, buildResp, buildBruiseInfo, buildFightAwardInfo, parseCreateRoleRequest, handlers };
}

'use strict';

// Compare commands referenced by the decompiled client with real server-stub handlers.
// Generic empty-frame fallback is intentionally NOT counted as an implementation.
const fs = require('fs');
const path = require('path');

const root = path.resolve(__dirname, '..');
const commandFile = path.join(root, 'exp-dll/scripts/com/gfp/core/CommandID.as');
const sourceRoots = ['exp-app/scripts', 'exp-dll/scripts'];
const stubFile = path.join(root, 'stub.js');
const protoFile = path.join(root, 'gameproto.js');
const logFile = path.join(root, 'stub.log');

function walk(dir, out = []) {
  if (!fs.existsSync(dir)) return out;
  for (const ent of fs.readdirSync(dir, { withFileTypes: true })) {
    const p = path.join(dir, ent.name);
    if (ent.isDirectory()) walk(p, out);
    else if (ent.isFile() && ent.name.endsWith('.as')) out.push(p);
  }
  return out;
}

const commandSrc = fs.readFileSync(commandFile, 'utf8');
const commandNameToID = new Map();
const commands = new Map();
const definitions = [...commandSrc.matchAll(/public\s+static\s+const\s+(\w+)\s*:\s*uint\s*=\s*(\d+)\s*;/g)];
for (const m of definitions) {
  const name = m[1], id = Number(m[2]);
  commandNameToID.set(name, id);
  const names = commands.get(id) || [];
  names.push(name);
  commands.set(id, names);
}

const responseClasses = new Map();
const classRegisterFile = path.join(root, 'exp-app/scripts/com/gfp/app/ClassRegister.as');
if (fs.existsSync(classRegisterFile)) {
  const text = fs.readFileSync(classRegisterFile, 'utf8');
  for (const m of text.matchAll(/registerClass\(CommandID\.(\w+)\s*,\s*(\w+)\s*\)/g)) {
    const id = commandNameToID.get(m[1]);
    if (id != null) responseClasses.set(id, m[2]);
  }
}

const uses = new Map();
for (const srcRoot of sourceRoots) {
  for (const file of walk(path.join(root, srcRoot))) {
    const text = fs.readFileSync(file, 'utf8');
    for (const m of text.matchAll(/CommandID\.(\w+)/g)) {
      const name = m[1];
      const idMatch = commandSrc.match(new RegExp(`public\\s+static\\s+const\\s+${name}\\s*:\\s*uint\\s*=\\s*(\\d+)\\s*;`));
      if (!idMatch) continue;
      const id = Number(idMatch[1]);
      const row = uses.get(id) || { refs: 0, sendRefs: 0, listenerRefs: 0, files: new Set() };
      row.refs++;
      const lineStart = text.lastIndexOf('\n', m.index) + 1;
      const lineEnd = text.indexOf('\n', m.index);
      const line = text.slice(lineStart, lineEnd < 0 ? text.length : lineEnd);
      if (/send\s*\(/.test(line)) row.sendRefs++;
      if (/addCmdListener|removeCmdListener/.test(line)) row.listenerRefs++;
      row.files.add(path.relative(root, file).replace(/\\/g, '/'));
      uses.set(id, row);
    }
  }
}

const proto = fs.readFileSync(protoFile, 'utf8');
const stub = fs.readFileSync(stubFile, 'utf8');
const protoIDs = new Set([...proto.matchAll(/^\s*(\d+)\s*:/gm)].map(m => Number(m[1])));
const stubExplicitIDs = new Set();
// 兼容两代写法：① 旧：Object.assign({显式}, Object.fromEntries(gameproto...))
//                ② 新：Object.assign({}, gameprotoWrapped, {显式})（gameproto 作兜底，避免空壳覆盖修复过的显式 handler）
const legacyStart = stub.indexOf('const handlers = Object.assign({');
const legacyEnd = stub.indexOf('}, Object.fromEntries(', legacyStart);
if (legacyStart >= 0 && legacyEnd > legacyStart) {
  const body = stub.slice(legacyStart, legacyEnd);
  for (const m of body.matchAll(/^\s*(\d+)\s*:/gm)) stubExplicitIDs.add(Number(m[1]));
}
const wrappedStart = stub.indexOf('const handlers = Object.assign({}, gameprotoWrapped, {');
const wrappedEnd = stub.indexOf('\n});', wrappedStart);
if (wrappedStart >= 0 && wrappedEnd > wrappedStart) {
  const body = stub.slice(wrappedStart, wrappedEnd);
  for (const m of body.matchAll(/^\s*(\d+)\s*:/gm)) stubExplicitIDs.add(Number(m[1]));
}
for (const m of stub.matchAll(/handlers\[(\d+)\]\s*=/g)) stubExplicitIDs.add(Number(m[1]));
for (const id of [2201, 2202, 2206, 2211, 2268]) {
  if (stub.includes(`wrapTaskCmd(${id},`)) stubExplicitIDs.add(id);
}

const runtime = new Map();
if (fs.existsSync(logFile)) {
  const log = fs.readFileSync(logFile, 'utf8');
  for (const line of log.split(/\r?\n/)) {
    let m = line.match(/C>S cmd=(\d+)/);
    if (m) {
      const id = Number(m[1]);
      const row = runtime.get(id) || { requests: 0, unhandled: 0, errors: 0 };
      row.requests++;
      if (/result=\d+ error=(?!0\b)\d+/.test(line)) row.errors++;
      runtime.set(id, row);
    }
    m = line.match(/UNHANDLED cmd=(\d+)/);
    if (m) {
      const id = Number(m[1]);
      const row = runtime.get(id) || { requests: 0, unhandled: 0, errors: 0 };
      row.unhandled++;
      runtime.set(id, row);
    }
  }
}

const rows = [...commands.entries()].map(([id, names]) => {
  const use = uses.get(id) || { refs: 0, sendRefs: 0, listenerRefs: 0, files: new Set() };
  const run = runtime.get(id) || { requests: 0, unhandled: 0, errors: 0 };
  const hasStub = stubExplicitIDs.has(id);
  const hasProto = protoIDs.has(id);
  const pushOnly = use.sendRefs === 0 && use.listenerRefs > 0;
  const status = hasStub ? 'stub-specific' : hasProto ? 'gameproto-handler' : pushOnly ? 'server-push-only' : 'missing-empty-fallback';
  return { id, names, status, responseClass: responseClasses.get(id) || '', ...use, ...run, files: [...use.files] };
}).sort((a, b) => a.id - b.id);

const counts = {
  commandDefinitions: definitions.length,
  uniqueCommandIDs: rows.length,
  referencedIDs: rows.filter(r => r.refs).length,
  referencedSendIDs: rows.filter(r => r.sendRefs).length,
  referencedMissingIDs: rows.filter(r => r.refs > 0 && r.status === 'missing-empty-fallback').length,
  referencedMissingSendIDs: rows.filter(r => r.sendRefs > 0 && r.status === 'missing-empty-fallback').length,
  serverSpecific: rows.filter(r => r.status === 'stub-specific').length,
  gameprotoHandlers: rows.filter(r => r.status === 'gameproto-handler').length,
  missingOrFallback: rows.filter(r => r.status === 'missing-empty-fallback').length,
  serverPushOnly: rows.filter(r => r.status === 'server-push-only').length,
  runtimeUnhandledIDs: rows.filter(r => r.unhandled).length,
  runtimeUnhandledRequests: rows.reduce((n, r) => n + r.unhandled, 0),
};

const esc = v => String(v ?? '').replace(/[\r\n,;]/g, ' ');
const csv = [
  'id,name,client_refs,send_refs,listener_refs,response_class,server_status,runtime_requests,historical_unhandled_count,request_header_error_nonzero_count,source_files',
  ...rows.map(r => [r.id, r.names.join('|'), r.refs, r.sendRefs, r.listenerRefs, r.responseClass, r.status,
    r.requests, r.unhandled, r.errors, r.files.slice(0, 6).join('|')].map(esc).join(',')),
].join('\n') + '\n';

const priority = rows.filter(r => r.refs > 0 && (r.unhandled > 0 || r.status === 'missing-empty-fallback'))
  .sort((a, b) => b.requests - a.requests || b.sendRefs - a.sendRefs || b.refs - a.refs);
const missingCalls = rows.filter(r => r.sendRefs > 0 && r.status === 'missing-empty-fallback')
  .sort((a, b) => b.sendRefs - a.sendRefs || b.refs - a.refs || a.id - b.id);
function featureCategory(row) {
  const n = row.names.join(' ');
  if (/(TEAM|FRIEND|MASTER|STUDENT|GROUP|PVP|RANK|WATCH|CITY_WAR|GLORY_FIGHT|INVITE|CHAT|RELATION)/i.test(n)) return 'social-team-multiplayer';
  if (/(BAG|ITEM|BUY|SELL|STORE|EXCHANGE|TRADE|COIN|GOLD)/i.test(n)) return 'inventory-economy';
  if (/(SUMMON|RIDE|SOUL)/i.test(n)) return 'summon-ride';
  if (/(DAILY|ACTIVITY|AWARD|REWARD)/i.test(n)) return 'daily-activity';
  if (/(FIGHT|STAGE|MOVE|JUMP|SKILL|MONSTER|PICKUP|MAP|TOLLGATE)/i.test(n)) return 'combat-world';
  return 'other';
}
const pendingCategories = new Map();
for (const r of missingCalls) {
  const c = featureCategory(r);
  pendingCategories.set(c, (pendingCategories.get(c) || 0) + 1);
}
const hot = rows.filter(r => r.requests > 0).sort((a, b) => b.requests - a.requests);
const md = [
  '# 客户端—离线服务端协议差异扫描',
  '',
  `扫描时间：${new Date().toISOString()}`, '',
  '> 范围：反编译客户端的 CommandID 与调用引用（exp-app/exp-dll）对照当前实际使用的 offline-live `stub.js`/`gameproto.js`。',
  '> 仓库中的 `offline/src` 是另一套 AS3 原型客户端，不是服务端实现；本仓库没有独立的旧版官方 Java 游戏服源码，因此不能据此做官方旧服源码逐函数对比。',
  '> 注意：命令存在通用“空成功帧”兜底不等于功能实现；此扫描只统计显式处理器。配置数据、资源模块和完整游戏逻辑不由命令表覆盖。',
  '', '## 汇总', '',
  '| 项目 | 数量 |', '|---|---:|',
  ...Object.entries(counts).map(([k, v]) => `| ${k} | ${v} |`),
  '', '## 运行日志中的未处理命令（优先修复）', '',
  '| 命令 | 客户端名称 | 请求次数 | 历史空兜底次数 | 当前服务端处理 | 客户端发送引用 | 主要调用文件 |',
  '|---:|---|---:|---:|---|---:|---|',
  ...priority.filter(r => r.unhandled || r.requests > 0).slice(0, 100).map(r =>
    `| ${r.id} | ${r.names.join(' / ') || '—'} | ${r.requests} | ${r.unhandled} | ${r.status} | ${r.sendRefs} | ${r.files.slice(0, 2).join('<br>') || '—'} |`),
  '', '## 静态客户端调用但服务端无请求处理器（按调用点优先级）', '',
  '按命令名称粗分类（用于划分实现批次，不替代逐命令语义分析）：',
  ...[...pendingCategories.entries()].sort((a, b) => b[1] - a[1]).map(([c, n]) => `- ${c}: ${n}`),
  '',
  '| 命令 | 名称 | 发送引用 | 客户端总引用 | 注册响应类 | 主要调用文件 |', '|---:|---|---:|---:|---|---|',
  ...missingCalls.slice(0, 40).map(r => `| ${r.id} | ${r.names.join(' / ') || '—'} | ${r.sendRefs} | ${r.refs} | ${r.responseClass || 'manual/none'} | ${r.files.slice(0, 2).join('<br>') || '—'} |`),
  '', '## 近期客户端实际请求最多的命令', '',
  '| 命令 | 名称 | 请求次数 | 有无显式处理 |', '|---:|---|---:|---|',
  ...hot.slice(0, 40).map(r => `| ${r.id} | ${r.names.join(' / ') || '—'} | ${r.requests} | ${r.status} |`),
  '', '## 差异状态解释', '',
  '- `stub-specific`：stub.js 有状态化/专用响应逻辑。',
  '- `gameproto-handler`：gameproto.js 有显式协议响应，但可能仍是静态或简化逻辑。',
  '- `server-push-only`：客户端只注册监听器、未见客户端发送调用；按服务端推送命令处理，不应误判为请求缺 handler。',
  '- `missing-empty-fallback`：无显式处理器；stub 当前可能用空体兜底，不能视为实现。',
  '- `historical_unhandled_count`：现存 stub.log 曾记录的 UNHANDLED 次数；日志包含旧版本运行，不能单独证明当前代码仍未处理。',
  '- `request_header_error_nonzero_count` 仅统计客户端请求帧头 error 字段非零；这是客户端请求上下文字段，不代表服务器报错。',
  '', '## 逐命令完整清单', '',
  `完整 ${definitions.length} 条常量定义（${rows.length} 个不同命令号）、客户端引用数、处理状态及运行计数见同目录 \`protocol-diff.csv\`。`,
  '', '## 当前已确认的高影响差异', '',
  '- `2451 PVP_MOVE`：运行日志曾多次 UNHANDLED；现显式按单人离线模式空确认（移动本地执行，官方服广播用于同步其他玩家）。',
  '- `2456 STAGE_QUIT`：显式返回客户端要求的 17 字节结果体，并清理桩侧战斗态；结算面板按钮依赖 2512 有效奖励数据才能安全销毁。',
  '- `523` 战斗任务完成：任务 ID 必须从当前 accepted 任务动态获取，不能写死为 522，否则子任务重复触发副本。',
  '- `108 CREATE_ROLE`：旧桩忽略创建请求，固定 `roleType=1`/昵称且只用内存计数；现从客户端请求解析角色类型、昵称并保存 `role.json`，107/1001/fight-ready 统一读取持久化角色。',
  '- `2454 ACTION_SKILL`：只由实际技能动作造成伤害；不再用 STAND(2104) 当攻击，也移除了 2404 后的定时自动击杀。',
  '- 背包交易/消耗/销毁/拾取：实现 `2601 BAG_BUYITEM`、`2602 BAG_BUYEQUIP`、`2607 BAG_USESKILLBOOK`、`2609 BAG_USEMEDICINE`、`2610/2611` 销毁道具/装备、`2457 ITEM_PICKUP`；道具、装备、金币和移除的初始装备持久化到 `inventory.json`，2605/2606/2612/2626 回读库存。击杀巴鲁推 2511 掉落，2457 拾取入包。',
  '- 召唤兽：`1001`、`2305/2312` 回白玉狐及属性；`2301` 按 CoreDLL HatchItem 映射孵化；`2304/2306/2315/2319/3005` 状态操作持久化 `summon.json`；`2307` 按 SummonXML roleID+1/Type/NextLv/needItem 进化；`2459` 单人技能动作空确认。`2323` 强化、喂养/属性成长仍待补。',
  '- `2209/2261 DAILY_ACTIVITY`：从客户端 BinaryData 294 导出 413 条 Restriction 定义，按 ID/type/cost/reward/Toplimit 结算并持久化日/周/月/终身领取次数；在线领奖与背包批量使用共用同一结算逻辑。`2289 GET_OFFLINE_EXP` 返回合法零收益结构。',
  '- `2103 MOVE`/`2105 JUMP`：现为无其他玩家可转发时的显式空确认；`2055 VIP_MONTH_NUM` 回 66B，满足客户端 seek 到 offset 65 后 readByte 的结构。',
  '- 移动速度：客户端 `UserModel.initial` 在 `serverSpeed==0` 时会按当前 `roleType` 读取 `RoleXMLInfo.getSpeed`；桩现在回 0，避免固定猜测值覆盖角色/怪物各自速度。',
  '- WASD 键盘移动映射经用户确认无需修改；不把该项计为服务端功能差异。',
  '- `2512 FIGHT_AWARD`：胜利前必须推完整 24×u32 `FightAwardInfo`；无该包会让 `FightAwardPanel.init()` 因 null 信息异常，按钮销毁路径也会二次异常。',
  '', '## 修复策略', '',
  '1. 先修真实客户端已触发且会阻断输入/退出/任务闭环的命令。',
  '2. 对每个命令先从客户端 listener/Info 类确定请求和响应序列化，再实现状态变化与持久化。',
  '3. 保留未知命令日志，不以空体假装成功；对不需要响应的单向命令显式标注。',
  '4. 每项修改需有协议级测试和真实窗口验证；资源/活动/商城等需额外对照对应配置数据。',
].join('\n') + '\n';

fs.writeFileSync(path.join(root, 'protocol-diff.csv'), csv, 'utf8');
fs.writeFileSync(path.join(root, 'PROTOCOL-DIFF.md'), md, 'utf8');
console.log(JSON.stringify(counts, null, 2));
console.log('wrote PROTOCOL-DIFF.md and protocol-diff.csv');

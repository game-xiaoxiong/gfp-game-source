'use strict';
// =============================================================================
// 协议覆盖率校验（M2 验收）
// 校验自定义客户端逻辑协议（9101-9107）已在 stub 的 handlers 中注册，
// 且每个 handler 对空请求都能返回合法 Buffer，不抛异常。
// 用法：node tools/verify-protocol.js
// =============================================================================
const gp = require('../server/gameproto');
const H = require('../server/clientlogic').handlers;
const stubHandlers = require('../server/stub').handlers;

const IDS = [9101, 9102, 9103, 9104, 9105, 9106, 9107, 9108, 9109];
let errors = 0;
function fail(m) { console.log('  [FAIL] ' + m); errors++; }
function ok(m) { console.log('  [ OK ] ' + m); }

console.log('== 协议覆盖率校验 ==');

// 1. clientlogic 已导出
for (const id of IDS) {
  if (typeof H[id] !== 'function') { fail('clientlogic 缺少 handler ' + id); continue; }
  try {
    const out = H[id](99099, Buffer.alloc(0));
    if (!Buffer.isBuffer(out)) fail('handler ' + id + ' 未返回 Buffer');
    else ok('clientlogic ' + id + ' -> ' + out.length + 'B');
  } catch (e) {
    fail('handler ' + id + ' 抛异常: ' + e.message);
  }
}

// 2. stub 已合并注册（帧级 handler）
for (const id of IDS) {
  if (typeof stubHandlers[id] !== 'function') fail('stub.handlers 缺少 ' + id);
  else ok('stub.handlers[' + id + '] 已注册');
}

// 3. 清理测试状态
try { require('fs').rmSync(require('../server/gamestate').STATE_DIR + '/gs_99099.json'); } catch (e) {}

console.log('');
if (errors === 0) { console.log('ALL OK: 协议注册完整'); process.exit(0); }
else { console.log('FAILED: ' + errors + ' 项'); process.exit(1); }

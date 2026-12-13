'use strict';
// =============================================================================
// 权威状态 API 测试（M3 验收）
// 启动 server，通过 HTTP 走完整流程，断言服务端权威结算与防作弊。
// 用法：node tools/test-api.js
// =============================================================================
const http = require('http');
const fs = require('fs');
const serverMod = require('../server/server.js');
const gs = require('../server/gamestate');

const UID = 88001;
try { fs.rmSync(gs.STATE_DIR + '/gs_' + UID + '.json'); } catch (e) {}

let pass = 0, fail = 0;
function eq(name, got, want) {
  const ok = got === want;
  console.log((ok ? '  [ OK ] ' : '  [FAIL] ') + name + ' = ' + JSON.stringify(got) + (ok ? '' : ' (want ' + JSON.stringify(want) + ')'));
  ok ? pass++ : fail++;
}

function req(port, method, path, body) {
  return new Promise((resolve) => {
    const data = body ? Buffer.from(JSON.stringify(body)) : null;
    const r = http.request({ host: '127.0.0.1', port, method, path, headers: data ? { 'content-type': 'application/json', 'content-length': data.length } : {} }, (res) => {
      const chunks = [];
      res.on('data', (c) => chunks.push(c));
      res.on('end', () => {
        let j = null; try { j = JSON.parse(Buffer.concat(chunks).toString('utf8')); } catch (e) {}
        resolve({ status: res.statusCode, body: j });
      });
    });
    r.on('error', (e) => resolve({ status: 'ERR', body: { message: e.message } }));
    if (data) r.write(data);
    r.end();
  });
}

serverMod.start(8001, 0).then(async (port) => {
  const GET = (p) => req(port, 'GET', p);
  const POST = (p, b) => req(port, 'POST', p, b);

  console.log('== 新建角色 ==');
  let r = await POST('/api/state', { uid: UID, roleId: 1, name: '测试侠' });
  eq('state ok', r.body.ok, true);
  eq('money', r.body.state.money, 200);
  eq('level', r.body.state.level, 1);
  eq('name', r.body.state.name, '测试侠');

  console.log('== 任务 4 ==');
  r = await POST('/api/task/accept', { uid: UID, taskId: 4 });
  eq('accept4', r.body.ok, true);
  r = await POST('/api/task/complete', { uid: UID, taskId: 4 });
  eq('complete4 ok', r.body.ok, true);
  eq('complete4 money', r.body.money, 241);
  eq('complete4 level', r.body.level, 2);
  r = await GET('/api/task/sync?uid=' + UID);
  eq('sync done[0]', r.body.snapshot.done[0], 4);

  console.log('== 任务 6（需徽章）==');
  await POST('/api/task/accept', { uid: UID, taskId: 6 });
  r = await POST('/api/task/complete', { uid: UID, taskId: 6 });
  eq('complete6 no badge', r.body.ok, false);
  r = await POST('/api/item/add', { uid: UID, itemId: 1500063, count: 1 });
  eq('grant badge', r.body.ok, true);
  r = await POST('/api/task/complete', { uid: UID, taskId: 6 });
  eq('complete6 ok', r.body.ok, true);
  eq('complete6 money', r.body.money, 600);

  console.log('== 任务 7（需琥珀）==');
  await POST('/api/task/accept', { uid: UID, taskId: 7 });
  await POST('/api/item/add', { uid: UID, itemId: 100611, count: 1 });
  r = await POST('/api/task/complete', { uid: UID, taskId: 7 });
  eq('complete7 ok', r.body.ok, true);
  eq('complete7 money', r.body.money, 1206);

  console.log('== 权威状态 ==');
  r = await GET('/api/state?uid=' + UID);
  eq('final money', r.body.state.money, 2247);
  eq('final level', r.body.state.level, 3);

  console.log('== 装备（Lv3 基础 atk 38）==');
  await POST('/api/item/add', { uid: UID, itemId: 100001, count: 1 });
  r = await POST('/api/equip', { uid: UID, itemId: 100001 });
  eq('equip atk', r.body.atk, 49);
  r = await POST('/api/unequip', { uid: UID, part: 4 });
  eq('unequip atk', r.body.atk, 38);

  console.log('== 权威购买（价格服务端计算）==');
  r = await POST('/api/buy', { uid: UID, itemId: 1303001, count: 1 });
  eq('buy ok', r.body.ok, true);
  eq('buy price (shopProducts=1)', r.body.price, 1);
  eq('buy item count', r.body.count, 1);
  // 防作弊：客户端无法指定更低价
  r = await POST('/api/buy', { uid: UID, itemId: 1303001, count: 1, price: 0 });
  eq('buy ignores client price', r.body.price, 1);

  console.log('== 攻击 / 击杀（服务端计算，防作弊）==');
  r = await POST('/api/attack', { uid: UID });
  eq('attack dmg in [38,43]', r.body.dmg >= 38 && r.body.dmg <= 43, true);
  const before = (await GET('/api/state?uid=' + UID)).body.state.money;
  r = await POST('/api/kill', { uid: UID, monsterId: 1, isBoss: false });
  eq('kill money in [8,25]', r.body.money >= 8 && r.body.money <= 25, true);
  eq('kill exp=60', r.body.exp, 60);
  const after = (await GET('/api/state?uid=' + UID)).body.state.money;
  eq('server applied kill money (authoritative)', after, before + r.body.money);
  // 防作弊：客户端无法通过 body 直接指定金额
  r = await POST('/api/kill', { uid: UID, monsterId: 1, isBoss: false, money: 99999999, exp: 99999999 });
  eq('kill ignores client money (<=25)', r.body.money <= 25, true);

  console.log('== 断线重连：重新拉状态 ==');
  r = await GET('/api/state?uid=' + UID);
  eq('reconnect keeps money', r.body.state.money >= 2247, true);

  try { fs.rmSync(gs.STATE_DIR + '/gs_' + UID + '.json'); } catch (e) {}

  console.log('');
  if (fail === 0) { console.log('ALL OK: 权威 API 通过 (' + pass + ' checks)'); process.exit(0); }
  else { console.log('FAILED: ' + fail + ' / ' + (pass + fail)); process.exit(1); }
});

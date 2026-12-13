'use strict';
// 从客户端内嵌 TollgateXMLInfo（ClientCoreDLL.swf）导出 stage 配置表，
// 供离线 stub 在 2406/2410 STAGE_ENTRY 时返回真实 mapId/tranPos 并生成对应怪物。
// 同时从 config/server/monsters.xml 取怪物名/血量作为 2508 STAGE_USER_LIST 数据源。
const fs = require('fs');
const path = require('path');
const zlib = require('zlib');
const root = path.resolve(__dirname, '..');
let buf = fs.readFileSync(path.join(root, '..', 'swf', 'ClientCoreDLL.swf'));
if (buf.toString('ascii', 0, 3) === 'CWS') {
  buf = Buffer.concat([Buffer.from('FWS'), buf.subarray(3, 8), zlib.inflateSync(buf.subarray(8))]);
}
const txt = buf.toString('utf8');

// ---- monsters.xml: ID -> {name, lv, hp} ----
const monsters = {};
try {
  const mx = fs.readFileSync(path.join(root, '..', 'config', 'server', 'monsters.xml'), 'utf8');
  const re = /<Monster\s+([^>]*?)\/?>/g;
  let m;
  while ((m = re.exec(mx))) {
    const attrs = m[1];
    const id = /\bID="(\d+)"/.exec(attrs);
    if (!id) continue;
    const name = /\bName="([^"]*)"/.exec(attrs);
    const lv = /\bLv="(\d+)"/.exec(attrs);
    const hp = /\bHp="(\d+)"/.exec(attrs);
    monsters[Number(id[1])] = {
      name: name ? name[1] : '',
      lv: lv ? Number(lv[1]) : 1,
      hp: hp ? Number(hp[1]) : 500,
    };
  }
} catch (e) { console.log('monsters.xml read fail', e.message); }
console.log('monsters parsed', Object.keys(monsters).length);

// ---- stage (tollgate) config ----
const stages = {};
const re = /<stage\s+([^>]*?)(?:\/>|>([\s\S]*?)<\/stage>)/g;
let m;
while ((m = re.exec(txt))) {
  const attrs = m[1];
  const idm = /\bid="(\d+)"/.exec(attrs);
  if (!idm) continue;
  const id = Number(idm[1]);
  if (stages[id]) continue; // 取第一处（真实配置）
  const num = (k) => { const r = new RegExp('\\b' + k + '="(-?[\\d|,]+)"').exec(attrs); return r ? r[1] : null; };
  const str = (k) => { const r = new RegExp('\\b' + k + '="([^"]*)"').exec(attrs); return r ? r[1] : null; };
  const mapId = num('mapId');
  const tranPos = num('tranPos');
  const pos = num('pos');
  const monsterStr = num('monster');
  const list = monsterStr ? monsterStr.split(/[|,]/).map(Number).filter(Boolean) : [];
  stages[id] = {
    id,
    name: str('name') || '',
    mapId: mapId ? Number(mapId) : 0,
    tranPos: tranPos ? tranPos.split(',').map(Number) : null,
    pos: pos ? pos.split(',').map(Number) : null,
    monsters: list,
    minLv: num('minLv') ? Number(num('minLv')) : 0,
    maxLv: num('maxLv') ? Number(num('maxLv')) : 0,
    rootId: num('rootId') ? Number(num('rootId')) : 0,
  };
}
console.log('stages parsed', Object.keys(stages).length);

// 每关的 boss = monster 列表最后一项（无则 0）
for (const s of Object.values(stages)) {
  s.boss = s.monsters.length ? s.monsters[s.monsters.length - 1] : 0;
  const b = monsters[s.boss];
  s.bossName = b ? b.name : '';
  s.bossLv = b ? b.lv : 5;
  s.bossHp = b ? b.hp : 500;
}

// 本地可用的战斗地图 swf（swf/res/map/swf/<id>.swf + cdn-cache 代理缓存）
const mapDir = path.join(root, '..', 'swf', 'res', 'map', 'swf');
const cacheDir = path.join(root, '..', 'config', 'cdn-cache');
const haveMap = new Set();
try { for (const f of fs.readdirSync(mapDir)) if (f.endsWith('.swf')) haveMap.add(Number(f.replace('.swf', ''))); } catch (e) {}
try {
  for (const f of fs.readdirSync(cacheDir)) {
    const m = /^res__map__swf__(\d+)\.swf$/.exec(f);
    if (m) haveMap.add(Number(m[1]));
  }
} catch (e) {}
const FALLBACK_MAP = haveMap.has(1) ? 1 : [...haveMap][0];

// 特殊任务关（如 902）在 TollgateXMLInfo 里没有 mapId/mapInstant，
// 真实战斗地图 id 在 res/map/btl/<stage>.xml 的 begin 属性（902→1090201 武圣大殿）。
// 玩家入场坐标来自 res/map/config/<mapId>.xml 的 <node pos="x,y">。
let btlFixed = 0;
for (const s of Object.values(stages)) {
  if (s.mapId) continue;
  const bf = path.join(cacheDir, 'res__map__btl__' + s.id + '.xml');
  if (!fs.existsSync(bf)) continue;
  const bx = fs.readFileSync(bf, 'utf8');
  const bm = /begin="(\d+)"/.exec(bx);
  if (!bm) continue;
  s.mapId = Number(bm[1]);
  s.mapFromBtl = true;
  const cf = path.join(cacheDir, 'res__map__config__' + s.mapId + '.xml');
  if (fs.existsSync(cf)) {
    const pm = /pos="([\d,]+)"/.exec(fs.readFileSync(cf, 'utf8'));
    if (pm) s.tranPos = pm[1].split(',').map(Number);
  }
  // boss 出生点：玩家入场点右上方（避开地图边角/障碍）
  if (s.tranPos) s.bossPos = [s.tranPos[0] + 360, s.tranPos[1] - 120];
  btlFixed++;
}
console.log('btl map fixed', btlFixed, 'stages');

let missing = 0;
for (const s of Object.values(stages)) {
  if (!s.mapId || !haveMap.has(s.mapId)) { s.mapIdOrig = s.mapId; s.mapId = FALLBACK_MAP; missing++; }
}
console.log('map fallback applied on', missing, 'stages; fallback=', FALLBACK_MAP, 'haveMap=', haveMap.size);

const out = path.join(root, 'stage_config.json');
fs.writeFileSync(out, JSON.stringify(stages), 'utf8');
console.log('written', out, Object.keys(stages).length, 'stages');

const mout = path.join(root, 'monsters.json');
fs.writeFileSync(mout, JSON.stringify(monsters), 'utf8');
console.log('written', mout, Object.keys(monsters).length, 'monsters');
for (const id of [13008, 13003, 13021, 11003]) console.log('monster', id, JSON.stringify(monsters[id]));
for (const id of [1, 4, 902]) console.log(id, JSON.stringify(stages[id]));

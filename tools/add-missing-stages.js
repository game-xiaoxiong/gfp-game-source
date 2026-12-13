'use strict';
const fs = require('fs');
const path = require('path');

const stageConfigPath = path.join(__dirname, '..', 'server', 'stage_config.json');
const stages = JSON.parse(fs.readFileSync(stageConfigPath, 'utf8'));

// Add missing stages for later quest chain (Tasks 15, 27, 28, 29, 31)
// These appear to be escort/delivery tasks with monster_id=0, but taskengine classifies them as dungeon
// because they have steps.get_id. Create minimal configs to avoid crashes.

const missingStages = {
  // Task 15: 送交奇灵散 - likely a delivery task on map 13021
  '13021': {
    id: 13021,
    name: '奇灵散送达点',
    mapId: 13021, // use stage ID as mapId fallback
    tranPos: [500, 500],
    pos: [500, 500],
    monsters: [],
    minLv: 10,
    maxLv: 15,
    rootId: 0,
    boss: 0,
    bossName: '',
    bossLv: 0,
    bossHp: 0,
    isDelivery: true
  },
  // Task 27: 凝霜的变异
  '13023': {
    id: 13023,
    name: '凝霜变异区',
    mapId: 13023,
    tranPos: [500, 500],
    pos: [500, 500],
    monsters: [13023],
    minLv: 30,
    maxLv: 35,
    rootId: 0,
    boss: 13023,
    bossName: '凝霜变异体',
    bossLv: 35,
    bossHp: 8000
  },
  // Task 28: 护送之路
  '11100': {
    id: 11100,
    name: '护送路线',
    mapId: 11100,
    tranPos: [500, 500],
    pos: [500, 500],
    monsters: [],
    minLv: 30,
    maxLv: 35,
    rootId: 0,
    boss: 0,
    bossName: '',
    bossLv: 0,
    bossHp: 0,
    isEscort: true
  },
  // Task 29: 灭昆的兄弟摩伊
  '13025': {
    id: 13025,
    name: '摩伊巢穴',
    mapId: 13025,
    tranPos: [500, 500],
    pos: [500, 500],
    monsters: [13025],
    minLv: 35,
    maxLv: 40,
    rootId: 0,
    boss: 13025,
    bossName: '摩伊',
    bossLv: 40,
    bossHp: 12000
  },
  // Task 31: 神器的副器
  '13014': {
    id: 13014,
    name: '神器副本',
    mapId: 13014,
    tranPos: [500, 500],
    pos: [500, 500],
    monsters: [13014],
    minLv: 35,
    maxLv: 40,
    rootId: 0,
    boss: 13014,
    bossName: '神器守护者',
    bossLv: 40,
    bossHp: 15000
  }
};

let added = 0;
for (const [stageId, config] of Object.entries(missingStages)) {
  if (!stages[stageId]) {
    stages[stageId] = config;
    added++;
    console.log(`Added stage ${stageId}: ${config.name}`);
  }
}

fs.writeFileSync(stageConfigPath, JSON.stringify(stages), 'utf8');
console.log(`\nAdded ${added} missing stages to stage_config.json`);
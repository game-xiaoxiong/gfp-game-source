'use strict';
// =============================================================================
// 分级日志（M4）
// 级别：debug < info < warn < error。同时输出到 stdout 与日志文件。
// =============================================================================
const fs = require('fs');

const LEVELS = { debug: 10, info: 20, warn: 30, error: 40 };
let cfg = { level: 'info', file: null };

function configure(o) {
  if (o && o.level) cfg.level = o.level;
  if (o && o.file) cfg.file = o.file;
}

function write(level, msg) {
  if (LEVELS[level] < LEVELS[cfg.level]) return;
  const line = '[' + new Date().toISOString() + '] [' + level.toUpperCase() + '] ' + msg;
  process.stdout.write(line + '\n');
  if (cfg.file) {
    try { fs.appendFileSync(cfg.file, line + '\n'); } catch (e) {}
  }
}

module.exports = {
  configure,
  debug: (m) => write('debug', m),
  info: (m) => write('info', m),
  warn: (m) => write('warn', m),
  error: (m) => write('error', m),
  LEVELS,
};

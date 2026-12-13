'use strict';
// =============================================================================
// 外部化配置加载（M4）
// 优先读 server/config.json，环境变量可覆盖（GFP_CDN / GFP_LOG_LEVEL / GFP_STUB_PORT / GFP_HTTP_PORT）。
// =============================================================================
const fs = require('fs');
const path = require('path');

const DEFAULTS = {
  defaultStubPort: 8001,
  defaultHttpPort: 8000,
  cdn: 'http://gf.61.com',
  logLevel: 'info',
  logFile: 'server.log',
};

let fileCfg = {};
try {
  fileCfg = JSON.parse(fs.readFileSync(path.join(__dirname, 'config.json'), 'utf8'));
} catch (e) { /* 使用默认 */ }

function pickInt(env, fallback) {
  const n = Number(process.env[env]);
  return Number.isFinite(n) && n >= 0 ? Math.trunc(n) : fallback;
}

const config = {
  defaultStubPort: pickInt('GFP_STUB_PORT', fileCfg.defaultStubPort != null ? fileCfg.defaultStubPort : DEFAULTS.defaultStubPort),
  defaultHttpPort: pickInt('GFP_HTTP_PORT', fileCfg.defaultHttpPort != null ? fileCfg.defaultHttpPort : DEFAULTS.defaultHttpPort),
  cdn: process.env.GFP_CDN || fileCfg.cdn || DEFAULTS.cdn,
  logLevel: process.env.GFP_LOG_LEVEL || fileCfg.logLevel || DEFAULTS.logLevel,
  logFile: fileCfg.logFile || DEFAULTS.logFile,
};

module.exports = config;

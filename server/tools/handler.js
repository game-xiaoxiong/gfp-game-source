// 用法: node tools/handler.js MAP_ENTER BAG_GETITEM ...
// 输出：每个命令的 addCmdListener 注册点，以及对应 handler 函数体
const fs = require('fs');
const path = require('path');

const roots = [
  'E:/labubu/game/gfp-loc/offline-live/exp-app/scripts',
  'E:/labubu/game/gfp-loc/offline-live/exp-dll/scripts',
];
const files = [];
function walk(d) {
  for (const e of fs.readdirSync(d, { withFileTypes: true })) {
    const p = path.join(d, e.name);
    if (e.isDirectory()) walk(p);
    else if (e.name.endsWith('.as')) files.push(p);
  }
}
roots.forEach(walk);

const names = process.argv.slice(2);
for (const name of names) {
  console.log('='.repeat(70));
  console.log('### ' + name);
  const regs = [];
  for (const f of files) {
    const s = fs.readFileSync(f, 'utf8');
    if (!s.includes(name)) continue;
    const lines = s.split('\n');
    lines.forEach((ln, i) => {
      if (new RegExp('addCmdListener\\(CommandID\\.' + name + '\\b').test(ln)) {
        regs.push({ f, i, ln: ln.trim() });
      }
    });
  }
  if (!regs.length) { console.log('(no addCmdListener)'); continue; }
  for (const r of regs) {
    console.log('-- ' + r.f.replace('E:/labubu/game/gfp-loc/offline-live/', '') + ':' + (r.i + 1));
    console.log('   ' + r.ln);
    const m = /this\.(\w+)/.exec(r.ln);
    if (!m) { console.log('   (no this.handler)'); continue; }
    const fn = m[1];
    const s = fs.readFileSync(r.f, 'utf8');
    const lines = s.split('\n');
    const start = lines.findIndex((ln) => ln.includes('function ' + fn + '('));
    if (start < 0) { console.log('   (function body not found)'); continue; }
    // 从 start 开始，输出到缩进回到 private/public 级别且以 } 结束
    let depth = 0, started = false, out = [];
    for (let i = start; i < lines.length; i++) {
      const ln = lines[i];
      out.push(ln);
      for (const ch of ln) { if (ch === '{') { depth++; started = true; } else if (ch === '}') depth--; }
      if (started && depth <= 0) break;
      if (out.length > 90) { out.push('   ...(truncated)'); break; }
    }
    console.log(out.join('\n'));
  }
}

const fs = require('fs');
const src = fs.readFileSync('E:/labubu/game/gfp-loc/offline-live/exp-dll/scripts/com/gfp/core/CommandID.as', 'utf8');
const re = /const\s+(\w+):uint\s*=\s*(\d+);/g;
const m = {};
let r;
while ((r = re.exec(src))) m[r[2]] = r[1];
const cmds = process.argv.slice(2);
for (const c of cmds) console.log(c.padStart(5), m[c] || '?');

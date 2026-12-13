'use strict';
const fs = require('fs');
const xml = fs.readFileSync('mall.xml', 'latin1');
// 找所有含 StoreId="321286" 的 Product 节点
const re = /<Product\b[^>]*>[\s\S]*?<\/Product>/g;
let m;
console.log('=== storeID 321286 出现的 Product ===');
while ((m = re.exec(xml))) {
  if (m[0].includes('StoreId="321286"')) {
    const name = (m[0].match(/Name="([^"]*)"/) || [])[1];
    const type = (m[0].match(/Type="(\d+)"/) || [])[1];
    const icon = (m[0].match(/Icon="([^"]*)"/) || [])[1];
    const item = (m[0].match(/<Item\b[^>]*>/) || [''])[0];
    const store = (m[0].match(/<Store\b[^>]*>/) || [''])[0];
    console.log('Product:', 'Name=', name, 'Type=', type, 'Icon=', icon);
    console.log('  ', item.trim());
    console.log('  ', store.trim());
  }
}
// 检查高级冲级礼包(1700217)的所有 store
console.log('=== 检查 1700217 的所有 Store ===');
const re2 = /<Product\b[^>]*Icon="1700217"[^>]*>[\s\S]*?<\/Product>/g;
while ((m = re2.exec(xml))) {
  const type = (m[0].match(/Type="(\d+)"/) || [])[1];
  console.log('Product 1700217 Type=', type, 'stores=', (m[0].match(/StoreId="(\d+)"/g) || []).join(','));
}

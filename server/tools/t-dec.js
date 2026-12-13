const g=require('../gameproto');
console.log('2820 ->', g.gameDecrypt(Buffer.from('832e0c89afac8c6b10','hex')).toString('hex'), '(expect 00002711000003e8)');
console.log('2001 ->', g.gameDecrypt(Buffer.from('832eecadadaceccbedcdadcce44bcecd67ede66604','hex')).toString('hex'));
console.log('2101 ->', g.gameDecrypt(Buffer.from('832eccadb7accc2bf9cdcdec0e','hex')).toString('hex'));

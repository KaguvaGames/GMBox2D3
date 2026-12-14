// Drives GMBox2D3.js as GameMaker does (numbers, strings, ArrayBuffers), without a browser: node tools/web/node_test.mjs [file.js]
import fs from 'node:fs'; import vm from 'node:vm'; import path from 'node:path'; import { fileURLToPath } from 'node:url';
const root = path.join(path.dirname(fileURLToPath(import.meta.url)), '../..');
const file = process.argv[2] || path.join(root, 'source/GMBox2D3_gml/extensions/GMBox2D3/GMBox2D3.js');
const t0 = performance.now(); vm.runInThisContext(fs.readFileSync(file, 'utf8')); console.log('start', (performance.now() - t0).toFixed(1), 'ms');
const F = (n) => globalThis['__EXT_NATIVE__' + n];
let bad = 0; const check = (c, what) => { if (!c) { bad++; console.log('FAIL', what, F('box2d_last_error')()); } };
check(GMBox2D3_wasm.ready(), 'ready'); console.log(F('box2d_get_version')());
const pyramid = (steps) => {
  const w = F('box2d_world_create')(0, 320, 32), g = F('box2d_body_create')(w, 0, 640, 700, 0);
  F('box2d_shape_create_box')(g, 0, 4000, 20, 0, 10, 0, 0);
  for (let r = 0; r < 20; r++) for (let i = 0; i < 20 - r; i++) F('box2d_shape_create_box')(F('box2d_body_create')(w, 2, 300 + i * 33 + r * 16.5, 700 - 16 - r * 32.5, 0), 0, 32, 32, 0, 0, 0, 0);
  for (let i = 0; i < steps; i++) F('box2d_world_step')(w, 1 / 60, 4);
  return w;
};
let w = pyramid(300); const hash = F('box2d_world_get_hash')(w); console.log('pyramid', hash); check(hash === '83b62582d07e00d3', 'same bits as the Mac');
const args = new ArrayBuffer(256), a = new DataView(args), big = new ArrayBuffer(1 << 20), q = F('GMBox2D3_queue_buffer');
const b = F('box2d_body_create')(w, 2, 0, 0, 0); F('box2d_shape_create_circle')(b, 0, 0, 0, 10); F('box2d_body_set_name')(b, 'ñandú'); check(F('box2d_body_get_name')(b) === 'ñandú', 'names');
F('box2d_world_step')(w, 1 / 60, 4);
a.setFloat64(0, w, true); a.setInt32(8, 16, true); q(big, big.byteLength);
check(F('box2d_world_read_moves')(args, 12) >= 1, 'moves'); check(new Float32Array(big, 16, 4).some((v) => v !== 0), 'moves copied'); check(new Int32Array(big, 0, 4).every((v) => v === 0), 'nothing else touched');
const size = F('box2d_world_snapshot_size')(w); a.setInt32(8, 0, true); q(big, big.byteLength); check(F('box2d_world_snapshot_save')(args, 12) === size, 'snapshot');
const h = F('box2d_world_get_hash')(w); for (let i = 0; i < 20; i++) F('box2d_world_step')(w, 1 / 60, 4); check(F('box2d_world_get_hash')(w) !== h, 'moved on');
a.setInt32(12, size, true); q(big, big.byteLength); check(F('box2d_world_snapshot_restore')(args, 16) === 0, 'restore'); check(F('box2d_world_get_hash')(w) === h, 'same after restore');
const ret = new ArrayBuffer(8192); F('box2d_world_get_bounds')(w, ret, 8192); check(new Uint8Array(ret).some((v) => v), 'struct');
F('box2d_destroy_all')();
// speed: 30 x 30 pyramid, awake
w = F('box2d_world_create')(0, 320, 32); F('box2d_shape_create_box')(F('box2d_body_create')(w, 0, 0, 0, 0), 0, 8000, 20, 0, 10, 0, 0); F('box2d_world_set')(w, 9, 0);
for (let r = 0; r < 60; r++) for (let i = 0; i < 60 - r; i++) F('box2d_shape_create_box')(F('box2d_body_create')(w, 2, i * 33 + r * 16.5, -16 - r * 32.5, 0), 0, 32, 32, 0, 0, 0, 0);
for (let i = 0; i < 60; i++) F('box2d_world_step')(w, 1 / 60, 4);
const runs = []; for (let k = 0; k < 7; k++) { const t = performance.now(); for (let i = 0; i < 40; i++) F('box2d_world_step')(w, 1 / 60, 4); runs.push((performance.now() - t) / 40); }
console.log('1830 boxes:', runs.sort((x, y) => x - y)[3].toFixed(3), 'ms a step'); console.log(bad ? bad + ' FAILED' : 'all good'); process.exit(bad ? 1 : 0);

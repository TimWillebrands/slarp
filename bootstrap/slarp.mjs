// Makes ./slarp with the compiler in slarp.wasm:
//
//   node bootstrap/slarp.mjs [OUT [TARGET [MODULE]]]
//
// slarp.wasm only makes WebAssembly. So it makes a module of the compiler in src/ first, with all targets, and that makes OUT. With wasm
// as the TARGET, OUT is the next slarp.wasm. With a MODULE, that takes the place of slarp.wasm.
//
// ./nob.slarp bootstrap makes slarp.wasm, of src/bootstrap.slarp. This is written by hand, and only does what a module cannot do itself.
import fs from 'node:fs';
import { resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const stop = why => { fs.writeSync(2, `slarp: ${why}\n`); process.exit(1); };
// Bun 1.2.15 now and then makes another program of this, or never ends. Without its last step that makes code faster, it does not.
if (process.versions.bun && process.env.BUN_JSC_useOMGJIT !== '0') stop('Bun makes mistakes in this: use node, or set BUN_JSC_useOMGJIT=0');

const windows = process.platform === 'win32';
const here = { 'linux arm64': 'linux', 'linux x64': 'linux-x64', 'darwin arm64': 'macos', 'darwin x64': 'macos-x64', 'win32 x64': 'windows-x64' };
const beside = name => fileURLToPath(new URL(name, import.meta.url));
const [out = beside(windows ? '../slarp.exe' : '../slarp'), target = here[`${process.platform} ${process.arch}`], seed = beside('slarp.wasm')] =
  process.argv.slice(2).map((word, i) => i === 1 ? word : resolve(word));
if (!target) stop(`there is no slarp for ${process.platform} ${process.arch} yet. For another system, give a file and a target`);
process.chdir(beside('..')); // so the compiler gets the same paths everywhere, and makes the same of them

const read = path => { try { return { data: fs.readFileSync(path), at: 0 }; } catch { return stop(`cannot read ${path}`); } };

// One step of a compiler, in an instance of its own: call `name` with these texts and these files open. Gives the file that it writes.
function step(compiler, name, texts, files) {
  const written = [];
  const bytes = (from, size) => new Uint8Array(memory.buffer, from, Number(size));
  const text = from => { const all = Buffer.from(memory.buffer); return all.toString('utf8', from, all.indexOf(0, from)); };
  const env = {
    open: path => fs.existsSync(text(path)) ? BigInt(files.push(read(text(path))) - 1) : -1n,
    close: () => 0n,
    read: (fd, to, size) => {
      const file = files[Number(fd)], part = file.data.subarray(file.at, file.at + Number(size));
      bytes(to, part.length).set(part);
      file.at += part.length;
      return BigInt(part.length);
    },
    write: (fd, from, size) => {
      if (fd === 1n) written.push(bytes(from, size).slice()); else fs.writeSync(2, bytes(from, size));
      return size;
    },
    exit: code => process.exit(Number(code)), // it has said why
  };
  const { memory, ...run } = new WebAssembly.Instance(compiler, { env }).exports;
  let room = run.texts();
  run[name](...texts.map(s => { const from = room; room += Buffer.from(memory.buffer).write(`${s}\0`, from); return from; }));
  return { data: Buffer.concat(written), at: 0 };
}

const load = file => { try { return new WebAssembly.Module(file.data); } catch (e) { return stop(`this version of ${process.release.name} cannot run the compiler: ${e.message}`); } };
const front = (compiler, path) => step(compiler, 'front', [path, 'std'], [read(path), , , ]);
const back = (compiler, name, source, target) =>
  step(compiler, name, [target], [, , , front(compiler, source), front(compiler, `runtime/${target}.slarp`), read('runtime/windows.names')]);

const first = load(read(seed));
const made = target === 'wasm'
  ? back(first, 'module', 'src/bootstrap.slarp', 'wasm')
  : back(load(back(first, 'module', 'src/bootstrap-native.slarp', 'wasm')), 'program', 'src/slarp.slarp', target);
fs.rmSync(out, { force: true }); // it can be running, and macOS remembers what it knows of a file by its place on the disk
fs.writeFileSync(out, made.data, { mode: target === 'wasm' ? 0o644 : 0o755 });

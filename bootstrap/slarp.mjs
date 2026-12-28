#!/usr/bin/env node
// The compiler in slarp.wasm, as a command for Node.js or Bun:
//
//   node bootstrap/slarp.mjs                                          make ./slarp for this computer
//   node bootstrap/slarp.mjs com FILE -o OUT [--target TARGET]        compile something else, or for another system
//
// slarp.wasm is made by ./nob.slarp bootstrap, of src/bootstrap.slarp. This is written by hand, and as small as it can be: what the
// module cannot do itself is to read and write.
import fs from 'node:fs';
import { fileURLToPath } from 'node:url';

const here = { 'linux arm64': 'linux', 'linux x64': 'linux-x64', 'darwin arm64': 'macos' }[`${process.platform} ${process.arch}`];
const stop = why => { fs.writeSync(2, why); process.exit(1); };
const words = process.argv.length > 2 ? process.argv.slice(2) : ['com', 'src/slarp.slarp', '-o', 'slarp'];
const [command, source, to, out, on, target = here] = words;
if (command !== 'com' || to !== '-o' || !out || (on && on !== '--target') || words.length > 6)
  stop('usage: slarp.mjs [com FILE -o OUT [--target TARGET]]\n');
if (!target) stop(`slarp: it does not run on ${process.platform} ${process.arch} yet. It can make a program for another system, with --target\n`);

const slashes = path => process.platform === 'win32' ? path.replaceAll('\\', '/') : path; // the compiler finds what a file includes by its /
const beside = name => slashes(fileURLToPath(new URL(`../${name}`, import.meta.url)));
const compiler = new WebAssembly.Module(fs.readFileSync(new URL('slarp.wasm', import.meta.url)));
const open = path => ({ data: fs.readFileSync(path), at: 0 });

// One step of the compiler: an instance of its own, that gets these texts, and has these files open. Gives what it writes.
function step(name, texts, files) {
  const written = [];
  const at = (from, size) => Buffer.from(memory.buffer, from, Number(size));
  const text = from => { const all = Buffer.from(memory.buffer); return all.toString('utf8', from, all.indexOf(0, from)); };
  const env = {
    open: path => { try { return BigInt(files.push(open(text(path))) - 1); } catch { return -1n; } },
    close: () => 0n,
    read: (fd, to, size) => {
      const file = files[Number(fd)], part = file.data.subarray(file.at, file.at + Number(size));
      file.at += part.copy(at(to, size));
      return BigInt(part.length);
    },
    write: (fd, from, size) => {
      if (Number(fd) === 1) written.push(Buffer.from(at(from, size))); else fs.writeSync(2, at(from, size));
      return size;
    },
    exit: () => process.exit(1), // it only does that when something is wrong, and has said what
  };
  const { memory, ...run } = new WebAssembly.Instance(compiler, { env }).exports;
  let room = run.texts();
  run[name](...texts.map(s => { const from = room; room += at(from, 5000).write(`${s}\0`); return from; }));
  return { data: Buffer.concat(written), at: 0 };
}

const read = path => { try { return open(path); } catch { return stop(`slarp: cannot read ${path}\n`); } };
const front = path => step('front', [path, beside('std')], [read(path)]);
const program = step('back', [target], [, , , front(slashes(source)), front(beside(`runtime/${target}.slarp`))]);
fs.rmSync(out, { force: true }); // it can be running, and macOS remembers what it knows of a file by its place on the disk
fs.writeFileSync(out, program.data, { mode: 0o755 });

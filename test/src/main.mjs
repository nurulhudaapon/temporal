import { readFile } from "fs/promises";

let memory = null;

const buffer = await readFile("zig-out/bin/temporal.wasm");
const temporal = await WebAssembly.instantiate(buffer, {
  env: {
    console(ptr, len) {
      const bytes = new Uint8Array(memory.buffer, ptr, len);
      const message = new TextDecoder().decode(bytes);
      console.log(message);
    },
  },
});

memory = temporal.instance.exports.memory;
temporal.instance.exports._start();

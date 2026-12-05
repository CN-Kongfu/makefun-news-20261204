import { mkdir, readFile, writeFile } from 'node:fs/promises';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

// 成品保存在仓库中，比赛容器只需标准库即可逐字节输出。
const root = dirname(fileURLToPath(import.meta.url));
const image = await readFile(join(root, 'entry.png'));
const pngSignature = Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]);
if (image.length < 33 || !image.subarray(0, 8).equals(pngSignature)) {
  throw new Error('成品不是完整的 PNG 文件头');
}
const width = image.readUInt32BE(16);
const height = image.readUInt32BE(20);
if (width < 1 || height < 1 || width > 1024 || height > 1024) {
  throw new Error('图片尺寸超出参赛限制');
}
if (image.length > 1048576) {
  throw new Error('图片超过 1 MiB');
}

const output = process.env.MAKEFUN_OUTPUT_DIR || '/output';
await mkdir(output, { recursive: true });
await writeFile(join(output, 'entry.png'), image, { mode: 0o644 });

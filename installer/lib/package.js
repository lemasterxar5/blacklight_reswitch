// Builds the Blacklight ReSwitch package (one zip to extract to the root of the microSD) from the player's own copy
// of Prototype (Xbox 360), the NRO and the precompiled shader cache of the release, and the LSFG shaders made in the
// page from the player's own Lossless.dll.
//
// Package layout (the paths the port reads):
//   switch/prototype-nx/renut.nro                       the program
//   switch/prototype-nx/deko3d_shaders.bin (+ .idx)     the shader cache (DKSH), so the first run does not compile
//   switch/prototype-nx/lsfg/Cache/{Performance,Quality}/  the LSFG shaders (optional)
//   switch/prototype-nx/game_root/...                   the disc files (not in an update package)
// prototype.toml is not in it: the program writes it at its first start, and an update keeps the player's own.

import { ZipWriter, zipSize } from './zip.js';

export const ROOT = 'switch/prototype-nx';
const CHUNK = 16 * 1024 * 1024;

export async function sha256(bytes) {
  const digest = new Uint8Array(await crypto.subtle.digest('SHA-256', bytes));
  return [...digest].map((b) => b.toString(16).padStart(2, '0')).join('');
}

async function* chunksOf(file) {
  for (let offset = 0; offset < file.size; offset += CHUNK) {
    yield await file.read(offset, Math.min(CHUNK, file.size - offset));
  }
}

// The disc's system update folder ($SystemUpdate) and the files dumping tools leave next to the game stay out.
export function isGameFile(path) {
  return !path.startsWith('$') && !/(^|\/)(thumbs\.db|desktop\.ini|\.ds_store)$/i.test(path) && !/\.(nfo|sfv|md5)$/i.test(path);
}

// files: [{ path, size, read(offset, length) }]. Finds default.xex, checks the files the game needs and names the
// build of this executable. Returns { xexHash, build (null when this executable has none), missing: [paths] }.
export async function identifyGame(files, manifest) {
  const byPath = new Map(files.map((f) => [f.path.toLowerCase(), f]));
  const xex = byPath.get('default.xex');
  if (!xex) {
    const error = new Error('noXex');
    error.code = 'noXex';
    throw error;
  }
  const xexHash = await sha256(await xex.read(0, xex.size));
  const build = manifest.builds.find((b) => b.xex_sha256 === xexHash) || null;
  const missing = (manifest.required || []).filter((p) => !byPath.has(p.toLowerCase()));
  return { xexHash, build, missing };
}

// The release files of a build, as the page downloads them: their address names their SHA-256, so the service
// worker keeps the right version and never mixes two.
export function releaseFiles(build) {
  return [
    { url: `./release/${build.nro.file}?sha256=${build.nro.sha256}`, sha256: build.nro.sha256, path: `${ROOT}/${build.nro.target}` },
    ...build.shaders.map((s) => ({ url: `./release/${s.file}?sha256=${s.sha256}`, sha256: s.sha256, path: `${ROOT}/${s.target}` })),
  ];
}

// release: [{ path, bytes }] (checked by the caller); lsfg: [{ path (under lsfg/), data }] or null.
// sink: { write(Uint8Array), close() }. onSize(bytes) gets the exact size of the zip before its first byte.
// update: the program, the shaders and LSFG only, for a game that is already on the microSD.
export async function createPackage({ files, release, lsfg, update, sink, log, progress, onSize }) {
  const game = update ? [] : files.filter((f) => isGameFile(f.path))
    .sort((a, b) => a.path.toLowerCase().localeCompare(b.path.toLowerCase()));
  const extra = (lsfg || []).map((f) => ({ path: `${ROOT}/${f.path}`, bytes: f.data }));
  const entries = [
    ...release.map((r) => ({ path: r.path, size: r.bytes.length })),
    ...extra.map((e) => ({ path: e.path, size: e.bytes.length })),
    ...game.map((f) => ({ path: `${ROOT}/game_root/${f.path}`, size: f.size })),
  ];
  onSize(zipSize(entries));
  const total = entries.reduce((sum, e) => sum + e.size, 0);
  let done = 0;
  const advance = (n) => {
    done += n;
    progress(total ? done / total : 1);
  };
  const zip = new ZipWriter(sink);
  for (const r of release) {
    await zip.addBytes(r.path, r.bytes);
    advance(r.bytes.length);
    log('added', { path: r.path });
  }
  for (const e of extra) {
    await zip.addBytes(e.path, e.bytes);
    advance(e.bytes.length);
  }
  if (extra.length) {
    log('addedLsfg', { count: extra.length });
  }
  for (const f of game) {
    await zip.addFile(`${ROOT}/game_root/${f.path}`, f.size, chunksOf(f), (chunk) => advance(chunk.length));
    log('copied', { path: f.path });
  }
  await zip.finish();
  return { files: entries.length, bytes: total };
}

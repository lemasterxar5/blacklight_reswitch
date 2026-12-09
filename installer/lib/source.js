import { listIsoFiles } from './iso.js';

// The game as [{ path, size, read(offset, length) }]: an ISO, a chosen folder, or (local testing only, serve.py)
// files on the test server read by range.
export async function gameFiles(data) {
  if (data.kind === 'iso') {
    return listIsoFiles(data.file);
  }
  if (data.kind === 'test') {
    return data.entries.map(({ path, size, url }) => ({
      path,
      size,
      read: async (offset, length) => {
        if (!length) {
          return new Uint8Array(0);
        }
        for (let attempt = 0; ; attempt++) {
          try {
            const r = await fetch(url, { headers: { Range: `bytes=${offset}-${offset + length - 1}` } });
            return new Uint8Array(await r.arrayBuffer());
          } catch (error) {
            if (attempt === 4) {
              throw error;
            }
          }
        }
      },
    }));
  }
  return data.entries.map(({ path, file }) => ({
    path,
    size: file.size,
    read: async (offset, length) => new Uint8Array(await file.slice(offset, offset + length).arrayBuffer()),
  }));
}

// Builds the package off the main thread and streams the zip to the download service worker (sw.js).
import { gameFiles } from './lib/source.js';
import { createPackage, identifyGame, releaseFiles, sha256 } from './lib/package.js';
import { formatSize, setLanguage, t } from './lib/i18n.js';

const log = (key, params) => postMessage({ type: 'log', text: t(key, params) });
const progress = (fraction) => postMessage({ type: 'progress', fraction });

async function fetchBytes(url) {
  const response = await fetch(url);
  if (!response.ok) {
    throw new Error(t('downloadFailed', { url, status: response.status }));
  }
  return new Uint8Array(await response.arrayBuffer());
}

// Sends every write as one chunk, and only when the download has asked for more ("pull"). From nfsmw-nx-installer.
function portSink(port) {
  let credits = 0;
  let cancelled = false;
  let waiting = null;
  port.onmessage = ({ data }) => {
    if (data.type === 'pull') {
      credits++;
    } else if (data.type === 'cancel') {
      cancelled = true;
    }
    if (waiting) {
      const wake = waiting;
      waiting = null;
      wake();
    }
  };
  return {
    async write(bytes) {
      while (!credits) {
        if (cancelled) {
          throw new Error(t('cancelled'));
        }
        await new Promise((resolve) => (waiting = resolve));
      }
      if (cancelled) {
        throw new Error(t('cancelled'));
      }
      credits--;
      const copy = bytes.slice();
      port.postMessage({ type: 'chunk', buffer: copy.buffer }, [copy.buffer]);
    },
    async close() {
      port.postMessage({ type: 'end' });
    },
    fail(message) {
      port.postMessage({ type: 'error', message });
    },
  };
}

self.onmessage = async ({ data }) => {
  setLanguage(data.lang);
  const sink = portSink(data.port);
  try {
    log('readingFiles');
    const files = await gameFiles(data);
    const manifest = JSON.parse(new TextDecoder().decode(await fetchBytes('./release/manifest.json')));
    const { build, xexHash, missing } = await identifyGame(files, manifest);
    if (!build) {
      throw new Error(`${t('unsupported')} ${xexHash}`);
    }
    if (missing.length && !data.update) {
      throw new Error(t('missing', { list: missing.join(', ') }));
    }
    log('downloadingBuild');
    const release = [];
    for (const f of releaseFiles(build)) {
      const bytes = await fetchBytes(f.url);
      const hash = await sha256(bytes);
      if (hash !== f.sha256) {
        throw new Error(t('buildMismatch', { file: f.path.split('/').pop(), hash }));
      }
      release.push({ path: f.path, bytes });
    }
    const result = await createPackage({
      files,
      release,
      lsfg: data.lsfg,
      update: Boolean(data.update),
      sink,
      log,
      progress,
      onSize: (size) => postMessage({ type: 'size', size, text: formatSize(size) }),
    });
    postMessage({ type: 'done', result });
  } catch (error) {
    const message = error.code ? t(error.code) : error.message || String(error);
    sink.fail(message);
    postMessage({ type: 'error', message });
  }
};

import { gameFiles } from './lib/source.js';
import { identifyGame } from './lib/package.js';
import { prepareLsfg } from './lib/lsfg.js';
import { LANGUAGES, formatSize, getLanguage, preferredLanguage, setLanguage, t } from './lib/i18n.js';

const $ = (id) => document.getElementById(id);
const chosen = $('chosen');
const create = $('create');
const update = $('update');
const bar = $('bar');
const logBox = $('log');
const detected = $('detected');
const detectedTitle = $('detectedTitle');
const detectedText = $('detectedText');
const fingerprint = $('fingerprint');
const lsfgState = $('lsfgState');
const lsfgRemove = $('lsfgRemove');
const languages = $('languages');
const manifest = fetch('./release/manifest.json', { cache: 'no-cache' }).then((r) => r.json());
const LANGUAGE_KEY = 'blacklight-reswitch.language';

let source = null;
let check = 0;
let chosenView = null;
let detectedView = null;
let lsfg = null; // { files, bytes, seconds }
let lsfgView = null; // { kind: 'step'|'done'|'error', ... }
let busy = false;
let downloadFrame = null;

function log(text, error = false) {
  const line = document.createElement('div');
  line.textContent = text;
  if (error) {
    line.className = 'error';
  }
  logBox.appendChild(line);
  logBox.scrollTop = logBox.scrollHeight;
}

function renderChosen() {
  if (!chosenView) {
    chosen.textContent = t('nothingChosen');
  } else if (chosenView.count === undefined) {
    chosen.textContent = t('chosenFile', { name: chosenView.name, size: formatSize(chosenView.size) });
  } else {
    chosen.textContent = t('chosenFolder', { name: chosenView.name, count: chosenView.count, size: formatSize(chosenView.size) });
  }
}

function renderDetected() {
  const v = detectedView;
  detected.hidden = !v;
  if (!v) {
    return;
  }
  const states = { checking: '', supported: 'good' };
  detected.className = `detected ${states[v.kind] ?? 'bad'}`;
  fingerprint.hidden = !v.hash;
  fingerprint.textContent = v.hash || '';
  switch (v.kind) {
    case 'checking':
      detectedTitle.textContent = t('checking');
      detectedText.textContent = '';
      break;
    case 'supported':
      detectedTitle.textContent = 'Prototype';
      detectedText.textContent = t('supported', { edition: v.edition });
      break;
    case 'incomplete':
      detectedTitle.textContent = 'Prototype';
      detectedText.textContent = t('missing', { list: v.missing.join(', ') });
      break;
    case 'unsupported':
      detectedTitle.textContent = 'default.xex';
      detectedText.textContent = t('unsupported');
      break;
    case 'noXex':
      detectedTitle.textContent = 'default.xex';
      detectedText.textContent = t('noXex');
      break;
    case 'notIso':
      detectedTitle.textContent = t('error', { message: '' }).replace(/:\s*$/, '');
      detectedText.textContent = t('notIso', { message: v.message });
      break;
  }
}

function renderLsfg() {
  lsfgRemove.hidden = !lsfg;
  const v = lsfgView;
  lsfgState.className = 'chosen';
  if (!v) {
    lsfgState.textContent = t('lsfgNone');
  } else if (v.kind === 'step') {
    lsfgState.textContent = t('lsfgStep', { mode: t(v.mode === 'performance' ? 'lsfgPerformance' : 'lsfgQuality') });
  } else if (v.kind === 'done') {
    lsfgState.className = 'chosen good';
    lsfgState.textContent = t('lsfgDone', { count: lsfg.files.length, size: formatSize(lsfg.bytes), seconds: lsfg.seconds });
  } else {
    lsfgState.className = 'chosen error';
    lsfgState.textContent = v.code ? t(v.code) : t('lsfgError', { message: v.message });
  }
}

function setButtons() {
  const v = detectedView;
  const ready = !busy && v && v.kind === 'supported' && lsfgView?.kind !== 'step';
  create.disabled = !ready;
  // an update needs only default.xex to know the build: the rest of the game is already on the microSD
  update.disabled = !(!busy && v && (v.kind === 'supported' || v.kind === 'incomplete') && lsfgView?.kind !== 'step');
}

function applyLanguage(code) {
  setLanguage(code);
  document.documentElement.lang = getLanguage();
  for (const el of document.querySelectorAll('[data-i18n]')) {
    el.textContent = t(el.dataset.i18n);
  }
  for (const el of document.querySelectorAll('[data-i18n-html]')) {
    el.innerHTML = t(el.dataset.i18nHtml);
  }
  languages.setAttribute('aria-label', t('languageBar'));
  for (const button of languages.querySelectorAll('button')) {
    button.setAttribute('aria-pressed', String(button.dataset.lang === getLanguage()));
  }
  renderChosen();
  renderDetected();
  renderLsfg();
}

for (const { code, name } of LANGUAGES) {
  const button = document.createElement('button');
  button.type = 'button';
  button.dataset.lang = code;
  button.textContent = name;
  button.setAttribute('lang', code);
  button.addEventListener('click', () => {
    applyLanguage(code);
    try {
      localStorage.setItem(LANGUAGE_KEY, code);
    } catch {
      // blocked storage: the choice lasts for this visit
    }
  });
  languages.appendChild(button);
}
let saved = null;
try {
  saved = localStorage.getItem(LANGUAGE_KEY);
} catch {
  saved = null;
}
applyLanguage(preferredLanguage(saved));
setButtons();

// Identifies the copy as soon as it is chosen: the SHA-256 of default.xex names its build.
async function identify() {
  const id = ++check;
  detectedView = { kind: 'checking' };
  renderDetected();
  setButtons();
  try {
    const files = await gameFiles(source);
    const game = await identifyGame(files, await manifest);
    if (id !== check) {
      return;
    }
    if (!game.build) {
      detectedView = { kind: 'unsupported', hash: game.xexHash };
    } else if (game.missing.length) {
      detectedView = { kind: 'incomplete', missing: game.missing };
    } else {
      detectedView = { kind: 'supported', edition: game.build.edition };
    }
  } catch (error) {
    if (id !== check) {
      return;
    }
    detectedView = error.code === 'noXex' ? { kind: 'noXex' } : { kind: 'notIso', message: error.message };
  }
  renderDetected();
  setButtons();
}

$('iso').addEventListener('change', (event) => {
  const file = event.target.files[0];
  if (!file) {
    return;
  }
  source = { kind: 'iso', file };
  chosenView = { name: file.name, size: file.size };
  renderChosen();
  identify();
});

$('folder').addEventListener('change', (event) => {
  const list = [...event.target.files];
  if (!list.length) {
    return;
  }
  const top = list[0].webkitRelativePath.split('/')[0] + '/';
  const entries = list.map((file) => ({
    path: file.webkitRelativePath.startsWith(top) ? file.webkitRelativePath.slice(top.length) : file.webkitRelativePath,
    file,
  }));
  source = { kind: 'folder', entries };
  chosenView = { name: top.slice(0, -1), count: list.length, size: list.reduce((sum, f) => sum + f.size, 0) };
  renderChosen();
  identify();
});

$('dll').addEventListener('change', async (event) => {
  const file = event.target.files[0];
  event.target.value = '';
  if (!file) {
    return;
  }
  lsfg = null;
  const started = performance.now();
  lsfgView = { kind: 'step', mode: 'performance' };
  renderLsfg();
  setButtons();
  try {
    const files = await prepareLsfg(file, (mode) => {
      lsfgView = { kind: 'step', mode };
      renderLsfg();
    });
    lsfg = { files, bytes: files.reduce((s, f) => s + f.data.length, 0), seconds: Math.round((performance.now() - started) / 1000) };
    lsfgView = { kind: 'done' };
  } catch (error) {
    const code = { notDll: 'lsfgNotDll', missing: 'lsfgMissing' }[error.message];
    lsfgView = { kind: 'error', code, message: error.message };
  }
  renderLsfg();
  setButtons();
});

lsfgRemove.addEventListener('click', () => {
  lsfg = null;
  lsfgView = null;
  renderLsfg();
  setButtons();
});

// The zip is served by sw.js as a normal browser download, streamed while it is being made (nfsmw-nx-installer).
async function downloadHelper() {
  if (!('serviceWorker' in navigator)) {
    throw new Error('noStreaming');
  }
  await navigator.serviceWorker.register('./sw.js', { updateViaCache: 'none' });
  const registration = await navigator.serviceWorker.ready;
  if (!navigator.serviceWorker.controller) {
    const claimed = new Promise((resolve) => navigator.serviceWorker.addEventListener('controllerchange', resolve, { once: true }));
    registration.active.postMessage({ type: 'claim' });
    await claimed;
  }
  return navigator.serviceWorker.controller;
}
const helper = downloadHelper();
helper.catch(() => {});

async function makePackage(onlyUpdate) {
  if (!source || busy) {
    return;
  }
  let controller;
  try {
    controller = await helper;
  } catch (error) {
    log(t('error', { message: error.message === 'noStreaming' ? t('noStreaming') : error.message }), true);
    return;
  }
  const filename = onlyUpdate ? 'blacklight_reswitch-update.zip' : 'blacklight_reswitch.zip';
  busy = true;
  setButtons();
  bar.hidden = false;
  bar.value = 0;
  logBox.textContent = '';
  const started = Date.now();
  const channel = new MessageChannel();
  const keepAlive = setInterval(() => controller.postMessage({ type: 'ping' }), 10000);
  const worker = new Worker('./worker.js', { type: 'module' });
  const finish = () => {
    clearInterval(keepAlive);
    worker.terminate();
    busy = false;
    setButtons();
  };
  worker.onmessage = async ({ data }) => {
    if (data.type === 'log') {
      log(data.text);
    } else if (data.type === 'progress') {
      bar.value = data.fraction;
    } else if (data.type === 'size') {
      const id = `${Date.now()}-${Math.random().toString(36).slice(2)}`;
      const ack = new MessageChannel();
      const registered = new Promise((resolve) => (ack.port1.onmessage = resolve));
      controller.postMessage({ type: 'download', id, filename, size: data.size }, [channel.port2, ack.port2]);
      await registered;
      // a hidden frame opens the download: its request is a navigation, which always reaches the service worker
      downloadFrame?.remove();
      downloadFrame = document.createElement('iframe');
      downloadFrame.hidden = true;
      downloadFrame.src = `./download/${id}/${filename}`;
      document.body.appendChild(downloadFrame);
      log(t('downloadStarted', { size: data.text }));
    } else if (data.type === 'done') {
      bar.value = 1;
      log(t('finished', { seconds: Math.round((Date.now() - started) / 1000) }));
      finish();
    } else if (data.type === 'error') {
      log(t('error', { message: data.message }), true);
      finish();
    }
  };
  worker.onerror = (event) => {
    log(t('error', { message: event.message }), true);
    finish();
  };
  const lsfgFiles = lsfg ? lsfg.files.map((f) => ({ path: f.path, data: f.data })) : null;
  worker.postMessage({ ...source, lsfg: lsfgFiles, lang: getLanguage(), update: onlyUpdate, port: channel.port1 }, [channel.port1]);
}

create.addEventListener('click', () => makePackage(false));
update.addEventListener('click', () => makePackage(true));

// Local testing only (serve.py --game <folder>): the game folder served by the test server stands for a chosen folder.
if (new URLSearchParams(location.search).get('test') === 'iso') {
  fetch('./test/iso.json').then((r) => r.json()).then(({ name, size }) => {
    source = { kind: 'testIso', url: './test/iso', size };
    chosenView = { name, size };
    renderChosen();
    identify();
  });
} else if (new URLSearchParams(location.search).has('test')) {
  fetch('./test/list.json').then((r) => r.json()).then((entries) => {
    source = { kind: 'test', entries };
    chosenView = { name: 'test', count: entries.length, size: entries.reduce((s, e) => s + e.size, 0) };
    renderChosen();
    identify();
  });
}

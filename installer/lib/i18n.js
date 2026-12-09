// The page's texts in English and Spanish. Keys with HTML (<strong>, <code>, links) are only our own texts.

const TEXTS = {
  en: {
    lead: 'Builds the <strong>Nintendo Switch</strong> package of <strong>Prototype</strong> from your own <strong>Xbox 360</strong> copy. Everything runs in <strong>this browser</strong>: your game never leaves your computer.',
    step1: '1. Choose your game',
    formatIso: 'Disc image (.iso)',
    formatFolder: 'Extracted folder',
    ownCopy: '<strong>Important:</strong> you need your own original copy of Prototype for the Xbox 360: a disc image (<code>.iso</code>) or the folder with <code>default.xex</code> dumped from your own disc. Every game file in the package comes from your copy; this page supplies none of its own.',
    nothingChosen: 'Nothing chosen yet.',
    chosenFile: '{name} ({size})',
    chosenFolder: '{name}: {count} files ({size})',
    checking: 'Checking your copy…',
    supported: 'Supported copy: {edition}',
    unsupported: 'This default.xex has no Switch build yet. Its SHA-256:',
    missing: 'Files missing from this copy: {list}',
    noXex: 'default.xex was not found: choose the whole disc or the folder that holds it.',
    notIso: 'This is not an Xbox 360 disc image: {message}',
    step2: '2. Frame generation (optional)',
    lsfgText: 'For <strong>LSFG</strong> (60 fps shown from 30 real), choose <code>Lossless.dll</code> from your own copy of <a href="https://store.steampowered.com/app/993090/Lossless_Scaling/" target="_blank" rel="noopener">Lossless Scaling</a> (in its Steam folder). Its shaders are prepared here, for both the Performance and the Quality mode. Without it the game runs normally, with LSFG unavailable.',
    lsfgButton: 'Choose Lossless.dll',
    lsfgNone: 'Not chosen.',
    lsfgNotDll: 'This is not a Windows DLL.',
    lsfgMissing: 'The LSFG preparer is missing from this copy of the page.',
    lsfgStep: 'Preparing the {mode} shaders…',
    lsfgPerformance: 'performance',
    lsfgQuality: 'quality',
    lsfgDone: 'LSFG shaders ready: {count} files ({size}) in {seconds} s.',
    lsfgError: 'Could not prepare the LSFG shaders: {message}',
    lsfgRemove: 'Remove',
    step3: '3. Create the package',
    step3First: 'To install the game for the first time:',
    create: 'Create blacklight_reswitch.zip',
    step3Update: 'If the game is already on your microSD and you only want the new program and shaders (and LSFG):',
    createUpdate: 'Create blacklight_reswitch-update.zip',
    step4: '4. Copy it to the Switch',
    step4Extract: 'Extract the zip to the <strong>root</strong> of the microSD: it makes <code>switch/prototype-nx/</code>.',
    step4Start: '<strong>Make the four-core forwarder (required):</strong> in <a href="https://github.com/ITotalJustice/sphaira/releases" target="_blank" rel="noopener">Sphaira</a>, create a forwarder for <code>switch/prototype-nx/renut.nro</code> and start the game from it. The <strong>first</strong> launch writes the four-core file (<code>atmosphere/contents/&lt;id&gt;/exefs/main.npdm</code>); close the game and launch the forwarder <strong>again</strong>: from then on it runs on <strong>4 CPU cores</strong>. From the Homebrew Menu (title takeover) it gets only 3 cores and runs slower.',
    step4Clocks: 'Recommended clocks for a steady 30 fps: <strong>CPU 1428 MHz, GPU stock, RAM 1600 MHz</strong> (with sys-clk).',
    sourceCode: 'Source Code',
    credits: 'Based on <a href="https://stevensnd.github.io/nfsmw-nx-installer/" target="_blank" rel="noopener">nfsmw-nx installer</a> by <a href="https://github.com/StevensND/nfsmw-nx-installer" target="_blank" rel="noopener">StevensND</a>: the disc image reader, the zip writer and the streamed download come from it. LSFG preparation from the installer of <a href="https://lemasterxar5.github.io/celosia-nx/" target="_blank" rel="noopener">celosia nx</a>.',
    legal: 'Prototype is a trademark of Activision Publishing, Inc. The background artwork is © Activision Publishing, Inc. All rights reserved. Blacklight ReSwitch is an unofficial fan project and is not affiliated with, endorsed or sponsored by them, Nintendo or Microsoft. Nintendo Switch is a trademark of Nintendo; Xbox 360 is a trademark of Microsoft. This site does not host or distribute disc images or game data: your copy is read only inside your browser, is never uploaded, and its files are copied straight into the zip saved on your computer. You need your own legally obtained copy of the game. Disc reading and zip writing come from StevensND\'s nfsmw-nx installer; the LSFG preparer from celosia nx.',
    languageBar: 'Language',
    readingFiles: 'Reading your game files…',
    downloadingBuild: 'Downloading the program and the shaders…',
    added: 'Added {path}',
    addedLsfg: 'Added the LSFG shaders ({count} files)',
    copied: 'Copied {path}',
    downloadStarted: 'Download started ({size}). Keep this page open until it finishes.',
    finished: 'Done in {seconds} s.',
    error: 'Error: {message}',
    downloadFailed: '{url}: HTTP {status}',
    buildMismatch: 'The downloaded file {file} is not the expected one (SHA-256 {hash}). Reload the page and try again.',
    noStreaming: 'This browser cannot stream a download from the page. Use Chrome, Edge or Firefox on a computer.',
    cancelled: 'The download was cancelled.',
  },
  es: {
    lead: 'Crea el paquete de <strong>Prototype</strong> para <strong>Nintendo Switch</strong> a partir de tu propia copia de <strong>Xbox 360</strong>. Todo ocurre en <strong>este navegador</strong>: tu juego nunca sale de tu ordenador.',
    step1: '1. Elige tu juego',
    formatIso: 'Imagen de disco (.iso)',
    formatFolder: 'Carpeta extraída',
    ownCopy: '<strong>Importante:</strong> necesitas tu propia copia original de Prototype para Xbox 360: una imagen de disco (<code>.iso</code>) o la carpeta con <code>default.xex</code> extraída de tu propio disco. Todos los archivos del juego del paquete salen de tu copia; esta página no aporta ninguno.',
    nothingChosen: 'Todavía no has elegido nada.',
    chosenFile: '{name} ({size})',
    chosenFolder: '{name}: {count} archivos ({size})',
    checking: 'Comprobando tu copia…',
    supported: 'Copia compatible: {edition}',
    unsupported: 'Este default.xex aún no tiene build para Switch. Su SHA-256:',
    missing: 'Faltan archivos en esta copia: {list}',
    noXex: 'No se encontró default.xex: elige el disco completo o la carpeta que lo contiene.',
    notIso: 'Esto no es una imagen de disco de Xbox 360: {message}',
    step2: '2. Generación de fotogramas (opcional)',
    lsfgText: 'Para <strong>LSFG</strong> (60 fps en pantalla a partir de 30 reales), elige el <code>Lossless.dll</code> de tu propia copia de <a href="https://store.steampowered.com/app/993090/Lossless_Scaling/" target="_blank" rel="noopener">Lossless Scaling</a> (en su carpeta de Steam). Sus shaders se preparan aquí, para los modos Rendimiento y Calidad. Sin él el juego funciona igual, solo que sin LSFG.',
    lsfgButton: 'Elegir Lossless.dll',
    lsfgNone: 'Sin elegir.',
    lsfgNotDll: 'Esto no es una DLL de Windows.',
    lsfgMissing: 'Falta el preparador de LSFG en esta copia de la página.',
    lsfgStep: 'Preparando los shaders de {mode}…',
    lsfgPerformance: 'rendimiento',
    lsfgQuality: 'calidad',
    lsfgDone: 'Shaders de LSFG listos: {count} archivos ({size}) en {seconds} s.',
    lsfgError: 'No se pudieron preparar los shaders de LSFG: {message}',
    lsfgRemove: 'Quitar',
    step3: '3. Crea el paquete',
    step3First: 'Para instalar el juego por primera vez:',
    create: 'Crear blacklight_reswitch.zip',
    step3Update: 'Si el juego ya está en tu microSD y solo quieres el programa y los shaders nuevos (y LSFG):',
    createUpdate: 'Crear blacklight_reswitch-update.zip',
    step4: '4. Cópialo a la Switch',
    step4Extract: 'Extrae el zip en la <strong>raíz</strong> de la microSD: crea <code>switch/prototype-nx/</code>.',
    step4Start: '<strong>Crea el forwarder de 4 núcleos (obligatorio):</strong> en <a href="https://github.com/ITotalJustice/sphaira/releases" target="_blank" rel="noopener">Sphaira</a>, crea un forwarder de <code>switch/prototype-nx/renut.nro</code> y abre el juego desde él. El <strong>primer</strong> arranque escribe el archivo de 4 núcleos (<code>atmosphere/contents/&lt;id&gt;/exefs/main.npdm</code>); cierra el juego y abre el forwarder <strong>otra vez</strong>: desde entonces usa <strong>4 núcleos de CPU</strong>. Desde el Homebrew Menu (title takeover) solo tiene 3 núcleos y va más lento.',
    step4Clocks: 'Frecuencias recomendadas para 30 fps estables: <strong>CPU 1428 MHz, GPU de serie, RAM 1600 MHz</strong> (con sys-clk).',
    sourceCode: 'Código fuente',
    credits: 'Basado en el <a href="https://stevensnd.github.io/nfsmw-nx-installer/" target="_blank" rel="noopener">instalador de nfsmw-nx</a> de <a href="https://github.com/StevensND/nfsmw-nx-installer" target="_blank" rel="noopener">StevensND</a>: de él vienen el lector de imágenes de disco, el escritor de zip y la descarga en streaming. La preparación de LSFG, del instalador de <a href="https://lemasterxar5.github.io/celosia-nx/" target="_blank" rel="noopener">celosia nx</a>.',
    legal: 'Prototype es una marca de Activision Publishing, Inc. La imagen de fondo es © Activision Publishing, Inc. Todos los derechos reservados. Blacklight ReSwitch es un proyecto no oficial de fans y no está afiliado, respaldado ni patrocinado por ellos, Nintendo ni Microsoft. Nintendo Switch es una marca de Nintendo; Xbox 360 es una marca de Microsoft. Este sitio no aloja ni distribuye imágenes de disco ni datos del juego: tu copia solo se lee dentro de tu navegador, nunca se sube, y sus archivos se copian directamente al zip que se guarda en tu ordenador. Necesitas tu propia copia del juego obtenida legalmente.',
    languageBar: 'Idioma',
    readingFiles: 'Leyendo los archivos de tu juego…',
    downloadingBuild: 'Descargando el programa y los shaders…',
    added: 'Añadido {path}',
    addedLsfg: 'Añadidos los shaders de LSFG ({count} archivos)',
    copied: 'Copiado {path}',
    downloadStarted: 'Descarga iniciada ({size}). Mantén esta página abierta hasta que termine.',
    finished: 'Terminado en {seconds} s.',
    error: 'Error: {message}',
    downloadFailed: '{url}: HTTP {status}',
    buildMismatch: 'El archivo descargado {file} no es el esperado (SHA-256 {hash}). Recarga la página e inténtalo de nuevo.',
    noStreaming: 'Este navegador no puede generar la descarga desde la página. Usa Chrome, Edge o Firefox en un ordenador.',
    cancelled: 'Se canceló la descarga.',
  },
};

export const LANGUAGES = [{ code: 'en', name: 'English' }, { code: 'es', name: 'Español' }];
let current = 'en';

export function setLanguage(code) {
  current = TEXTS[code] ? code : 'en';
}

export function getLanguage() {
  return current;
}

export function preferredLanguage(saved) {
  if (saved && TEXTS[saved]) {
    return saved;
  }
  return (navigator.languages || [navigator.language || 'en']).some((l) => /^es\b/i.test(l)) ? 'es' : 'en';
}

export function t(key, params = {}) {
  const text = TEXTS[current][key] ?? TEXTS.en[key] ?? key;
  return text.replace(/\{(\w+)\}/g, (m, name) => (name in params ? String(params[name]) : m));
}

export function formatSize(n) {
  return n >= 1e9 ? `${(n / 1e9).toFixed(2)} GB` : n >= 1e6 ? `${(n / 1e6).toFixed(1)} MB` : `${Math.max(1, Math.round(n / 1e3))} KB`;
}

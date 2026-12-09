<h1 align=center>Blacklight ReSwitch</h1>

<p align=center>Port nativo de <b>Prototype</b> (Xbox 360) para Nintendo Switch: recompilación estática del ejecutable del
juego y renderizado nativo con deko3d, con generación de fotogramas LSFG.</p>

> [!IMPORTANT]
> Este repositorio contiene solo código fuente. No incluye archivos del juego, ni el NRO, ni código generado a partir
> del ejecutable del juego. Para compilarlo necesitas tu propia copia legal de Prototype para Xbox 360.

## Qué es

- **CPU:** el `default.xex` del juego se recompila de PowerPC a código nativo ARM64 con
  [rexglue](sdk/). No es un emulador: el juego corre como un programa nativo de la Switch. Algunas funciones muy usadas
  (el skinning de la multitud, las listas de constantes, etc.) están reescritas a mano para ganar rendimiento.
- **GPU:** el renderer [Renut](https://github.com/masterspike52/reNut) traduce las llamadas Direct3D del juego y sus
  shaders de Xenos a deko3d, la API nativa de la GPU de la Switch. Está basado en
  [renut_nx_ultimate_base](https://github.com/ChanseyIsTheBest/renut_nx_ultimate_base).
- **Imagen fiel:** la imagen es la del original de Xbox 360, sin recortes gráficos para ganar rendimiento.

## LSFG (generación de fotogramas)

Blacklight ReSwitch incluye **LSFG** (Lossless Scaling Frame Generation) sobre deko3d, con
[lsfg-deko3d](app/thirdparty/lsfg-deko3d). La implementación sigue la de [celosia nx](https://github.com/lemasterxar5/colosia-nx).

- **Cómo funciona:** genera un fotograma intermedio por cada fotograma real. Con el juego limitado a 30 fps reales,
  la pantalla muestra 60.
- **Activarlo:** desde el menú del juego, que se abre con **L + R + −**. Ahí se enciende y se elige entre el modo
  *Rendimiento* y el modo *Calidad*.
- **Shaders necesarios:** LSFG necesita la caché de shaders hecha con **tu propia copia de `Lossless.dll`** (Lossless
  Scaling), preparada en el PC y copiada a `sdmc:/switch/prototype-nx/lsfg/Cache/`. No se distribuye aquí.

## Rendimiento con relojes de serie

Medido en consola con la prueba automática del proyecto: una partida guiada de 6 minutos, repetida dos veces. Se usó
la misma build y la misma configuración en las dos, y LSFG no cambia esta cifra, que cuenta solo fotogramas reales.

| Condiciones | fps medios | 1 % bajo |
| --- | --- | --- |
| Modo portátil, relojes de serie (CPU 1020 MHz, GPU 460,8 MHz, RAM 1331 MHz), densidad de multitud 50 %, MSAA 2x, resolución dinámica 540–720p | **24,7 – 24,9** | ~14 |

- **Con LSFG:** se muestran el doble de fotogramas que los reales, hasta 60 fps en pantalla con el límite de 30.
- **Objetivo:** 30 fps estables con multitud al 50 %, relojes de serie y sin recortes gráficos. Todavía no se alcanza.

## Frecuencias recomendadas

Para mantener los 30 fps en las zonas más cargadas:

| CPU | GPU | RAM |
| --- | --- | --- |
| **1428 MHz** | **De serie** | **1600 MHz** |

Subir las frecuencias requiere una herramienta de overclock como sys-clk. Úsala bajo tu responsabilidad.

## Compilación

Las herramientas y los pasos están en [docs/building.md](docs/building.md): devkitPro (devkitA64, libnx, deko3d), LLVM,
CMake/Ninja y Python 3. En resumen:

1. Extrae el disco y apunta `app/assets` a la carpeta que contiene `default.xex`.
2. `tools\build_host.bat` y `tools\build_pc.bat` generan el código recompilado y traducen los shaders.
3. `tools\build_switch.bat` crea el NRO.

**Icono:** el NRO usa `tools/switch/icon/prototype_icon.jpg`, que no se incluye porque es arte oficial del juego. Pon
ahí un JPG cuadrado de 256×256 de tu elección.

## Instalación en la consola

- Copia el NRO y `prototype.toml` a `sdmc:/switch/prototype-nx/`.
- Copia los archivos del disco a `sdmc:/switch/prototype-nx/game_root/`.
- Opcional: la caché de LSFG, como se explica arriba.

## Créditos

- **[rexglue](sdk/):** el SDK de recompilación estática.
- **[reNut](https://github.com/masterspike52/reNut):** el renderer original.
- **[renut_nx_ultimate_base](https://github.com/ChanseyIsTheBest/renut_nx_ultimate_base):** sobre ella se construyó
  este port, y reúne el trabajo de los ports de Switch de los que viene.
- **[celosia nx](https://github.com/lemasterxar5/colosia-nx) y lsfg-deko3d:** la generación de fotogramas.
- Las bibliotecas de terceros y sus licencias están en [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Licencia

GPL-3.0 ([LICENSE](LICENSE)). Prototype es una marca de sus respectivos dueños. Este proyecto no está afiliado ni
respaldado por ellos.

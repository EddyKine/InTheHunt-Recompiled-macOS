# In the Hunt Recompiled para Apple Silicon

Español · [English](README.en.md)

Proyecto no oficial de Luis Arias (EddyKine) para la edición estadounidense de PlayStation, **SLUS-00172**, basado en [PSXRecomp](https://github.com/RetroPortingToolKit/psxrecomp) y [recomp-ui](https://github.com/RetroPortingToolKit/recomp-ui). Se probó el arranque y la reproducción de audio de la versión Release en un Mac mini M4. No se ha validado toda la campaña ni otros equipos, regiones o plataformas.

El repositorio contiene la configuración y los scripts necesarios para generar la compilación localmente. **No incluye el juego, su ejecutable, código generado a partir del disco, una BIOS comercial ni un binario precompilado.** OpenBIOS es el firmware libre que aporta el proyecto base.

## 1. Requisitos

- Mac con Apple Silicon y las herramientas de línea de comandos de Xcode. Si no las tienes, ejecuta `xcode-select --install`.
- [Homebrew](https://brew.sh/), Git y las herramientas de compilación:

```bash
brew install cmake ninja pkgconf python sdl3 openssl@4 freetype harfbuzz
```

- Tu propia imagen de la edición USA de PS1. Usa el archivo **CUE** que referencia las 30 pistas y mantén todos sus archivos BIN junto a él con los nombres que aparecen en el CUE. Una ISO de solo datos no sustituye las pistas de audio.
- La configuración reconoce la Track 01 probada por SHA-1 `af17a02f7a967d3f2fdca37716b3269638337e39`. Ese valor corresponde a la **pista de datos**, no al CUE ni al disco completo. Puedes comprobarlo con `shasum -a 1 "/ruta/a/Track 01.bin"`.

## 2. Descargar y compilar

```bash
git clone https://github.com/EddyKine/InTheHunt-Recompiled-macOS.git
cd InTheHunt-Recompiled-macOS
bash build-macos.sh "/ruta/a/In the Hunt.cue"
```

Reemplaza la ruta del ejemplo por la de tu CUE. Puedes arrastrarlo desde Finder a Terminal para pegar su ruta. La primera compilación descarga dependencias y genera código a partir de tu disco local. Puede tardar varios minutos. El script descarga las dos dependencias en las revisiones exactas indicadas abajo. El script usa **Release + OpenBIOS**, la configuración probada en el M4.

## 3. Jugar

```bash
bash play-macos.sh
```

En el lanzador selecciona tu CUE, no una pista BIN suelta. No necesitas mover la imagen al repositorio. Si el audio se corta, comprueba que ejecutas `build/release/In_the_Hunt` y no una compilación de depuración (`quick`).

## Dependencias y créditos

- PSXRecomp: `e49a2b82f3686e29c408fb6fa73b2b43e5a082b4`.
- recomp-ui: `0e41fc28e67185e6f64613ae037d09b76c1f7ac4`.
- OpenBIOS y cada dependencia conservan sus propios avisos y licencias. El proyecto no está afiliado a Irem o Sony.

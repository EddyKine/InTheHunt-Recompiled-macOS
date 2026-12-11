# In the Hunt Recompiled for Apple Silicon

[Español](README.md) · English

An unofficial project by Luis Arias (EddyKine) for the North American PlayStation release, **SLUS-00172**, based on [PSXRecomp](https://github.com/RetroPortingToolKit/psxrecomp) and [recomp-ui](https://github.com/RetroPortingToolKit/recomp-ui). The Release build was tested for startup and audio playback on an M4 Mac mini. A full playthrough, other Macs, other disc regions, and other platforms have not been tested.

This repository contains the configuration and scripts to build the project locally. **It does not include the game, its original executable, code generated from the disc, a retail BIOS, or a prebuilt app.** The build uses the open-source OpenBIOS firmware provided by PSXRecomp.

## 1. Requirements

- A Mac with Apple Silicon and the Xcode Command Line Tools. If needed, run `xcode-select --install`.
- [Homebrew](https://brew.sh/), Git, and the following build tools and libraries:

```bash
brew install cmake ninja pkgconf python sdl3 openssl@4 freetype harfbuzz
```

- Your own disc image of the North American PS1 release. Use the **CUE** file that references all 30 tracks, and keep the BIN files beside it with the names specified in the CUE. A data-only ISO does not contain the CD audio tracks.
- The tested Track 01 has SHA-1 `af17a02f7a967d3f2fdca37716b3269638337e39`. This checksum is for the **data track**, not the CUE or the entire disc. To check it, run `shasum -a 1 "/path/to/Track 01.bin"`.

## 2. Clone and build

```bash
git clone https://github.com/EddyKine/InTheHunt-Recompiled-macOS.git
cd InTheHunt-Recompiled-macOS
bash build-macos.sh "/path/to/In the Hunt.cue"
```

Replace the example CUE path with your own. You can drag the file from Finder into Terminal to paste its path. The first build downloads the pinned dependencies and generates code from your local disc image; it may take several minutes. The script uses **Release + OpenBIOS**, the configuration tested on the M4.

## 3. Play

```bash
bash play-macos.sh
```

Select your CUE in the launcher, not an individual BIN track. You do not need to move your disc image into the repository. If the audio stutters, make sure you are running `build/release/In_the_Hunt`, not a debug (`quick`) build.

## Dependencies and credits

- PSXRecomp: `e49a2b82f3686e29c408fb6fa73b2b43e5a082b4`.
- recomp-ui: `0e41fc28e67185e6f64613ae037d09b76c1f7ac4`.
- OpenBIOS and the other dependencies retain their respective notices and licenses. This project is not affiliated with Irem or Sony.

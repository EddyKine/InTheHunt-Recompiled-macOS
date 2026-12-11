#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 ]]; then
  echo 'Uso: bash build-macos.sh "/ruta/al/disco/In the Hunt.cue"' >&2
  exit 2
fi
if [[ "$(uname -s)" != Darwin || "$(uname -m)" != arm64 ]]; then
  echo 'Esta guía está pensada para macOS en Apple Silicon.' >&2
  exit 2
fi
disc="$(cd "$(dirname "$1")" && pwd -P)/$(basename "$1")"
if [[ ! -f "$disc" || "$disc" != *.[cC][uU][eE] ]]; then
  echo "No se encontró el CUE: $disc" >&2
  exit 2
fi
cd "$(dirname "$0")"
for tool in cmake ninja python3 git; do
  command -v "$tool" >/dev/null || { echo "Falta $tool. Revisa el README." >&2; exit 1; }
done
xcrun --find clang >/dev/null
for info in 'psxrecomp e49a2b82f3686e29c408fb6fa73b2b43e5a082b4' 'recomp-ui 0e41fc28e67185e6f64613ae037d09b76c1f7ac4'; do
  read -r path pin <<< "$info"
  if [[ ! -e "$path" ]]; then
    git clone "https://github.com/RetroPortingToolKit/$path.git" "$path"
    git -C "$path" checkout --detach "$pin"
  fi
  if [[ ! -e "$path/.git" ]] || [[ "$(git -C "$path" rev-parse HEAD)" != "$pin" ]]; then
    echo "Se esperaba $path en $pin. No se modificó tu copia existente." >&2
    exit 1
  fi
  git -C "$path" submodule update --init --recursive
done
mkdir -p mods/preloaded/packages/slus-00172.diagnostics/1.0.0
cp -n diagnostics-template.toml mods/preloaded/packages/slus-00172.diagnostics/1.0.0/manifest.toml || true
python3 -u psxrecomp/tools/title.py build --project-root "$PWD" \
  --disc "$disc" --mode release --cmake-arg=-DPSXRECOMP_BIOS_STEMS=OpenBIOS
echo 'Compilación terminada. Para arrancar: bash play-macos.sh'

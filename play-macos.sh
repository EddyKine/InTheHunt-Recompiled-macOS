#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [[ ! -x build/release/In_the_Hunt ]]; then
  echo 'Primero compila el juego siguiendo el README.' >&2
  exit 1
fi
cd build/release
exec ./In_the_Hunt

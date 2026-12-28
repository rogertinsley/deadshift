#!/bin/sh
set -eu
if ! command -v wasm-ld >/dev/null || ! command -v clang >/dev/null; then
  sudo sed -i "s|http://deb.debian.org|https://deb.debian.org|g" /etc/apt/sources.list.d/debian.sources
  sudo apt-get update
  sudo apt-get install -y --no-install-recommends clang lld
fi
export PATH="$HOME/.blood/bin:$PATH"
if ! command -v blood >/dev/null; then sh install.sh --version 0.0.26; fi
blood --version
blood pkg search game
blood map --sig 'std.*sqrt*' 'std.*clamp*'

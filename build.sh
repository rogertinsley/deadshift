#!/bin/sh
set -eu
export PATH="$HOME/.blood/bin:$PATH"
blood test
blood check
blood lint
blood build --target wasm32 --emit cdylib -o core.wasm
python3 - <<'PY'
import base64, pathlib
p = pathlib.Path
p("Dead Shift.html").write_text(p("game.html").read_text().replace("WASM_DATA",base64.b64encode(p("core.wasm").read_bytes()).decode()))
PY

#!/bin/bash
# Compiles the extension to WebAssembly on the Mac (emsdk 4.0.15) and makes GMBox2D3.js here. From the laptop, Git Bash.
set -e
cd "$(dirname "$0")/../.."
bash tools/mac/sync_to_mac.sh
ssh macmini 'bash -s' <<'R'
source ~/tools/emsdk/emsdk_env.sh >/dev/null 2>&1
S=~/Github/GMBox2D3/source/GMBox2D3_gml/extensions/GMBox2D3/source; O=/tmp/gmbox2d3_wasm; rm -rf $O; mkdir -p $O; cd $O
INC="-I$S/third_party/box2d/include -I$S/third_party/box2d/src -I$S -I$S/src -I$S/src/native -I$S/code_gen"
F="-Os -DNDEBUG -msimd128 -msse2 -ffp-contract=off -fno-exceptions -fvisibility=hidden -ffunction-sections -fdata-sections"
for f in $S/third_party/box2d/src/*.c $S/src/native/gmb2_internal.c; do emcc -std=gnu17 $F -w $INC -c $f -o $(basename $f).o & done; wait
for f in $S/src/native/*.cpp $S/code_gen/native/*.cpp $S/code_gen/core/*.cpp; do em++ -std=c++17 $F -fno-rtti -Wall -Wextra $INC -c $f -o $(basename $f).o & done; wait
EXPORTS=$(grep -o '__EXT_NATIVE__[A-Za-z0-9_]*' $S/code_gen/native/GMBox2D3Internal_exports.h | sort -u | sed 's/^/,_/' | tr -d '\n')
em++ $F *.o -o GMBox2D3.wasm -sSTANDALONE_WASM --no-entry -sALLOW_MEMORY_GROWTH=1 -sINITIAL_MEMORY=16MB -sSTACK_SIZE=1MB \
  -sEXPORTED_FUNCTIONS=_malloc,_free$EXPORTS -sERROR_ON_UNDEFINED_SYMBOLS=0 -sFILESYSTEM=0 -Wl,--gc-sections
ls -la GMBox2D3.wasm
R
mkdir -p _work/web
scp -q macmini:/tmp/gmbox2d3_wasm/GMBox2D3.wasm _work/web/
python tools/web/make_web.py _work/web/GMBox2D3.wasm
python tools/web/make_web.py --yy

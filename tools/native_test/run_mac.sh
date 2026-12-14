#!/bin/bash
# Builds the native layer for this machine and runs smoke.cpp. From the laptop: tools/mac/sync_to_mac.sh, then this over SSH.
cd "$(dirname "$0")/../.."; R=$PWD; S=$R/source/GMBox2D3_gml/extensions/GMBox2D3/source
O=/tmp/gmbox2d3_smoke; mkdir -p $O; cd $O
INC="-I$S/third_party/box2d/include -I$S/third_party/box2d/src -I$S/src -I$S/src/native -I$S/code_gen"
FLAGS="${FLAGS:--O2 -DNDEBUG} -ffp-contract=off"
for f in $S/third_party/box2d/src/*.c $S/src/native/gmb2_internal.c; do
  o=$(basename $f).o; [ $o -nt $f ] || cc -std=gnu17 $FLAGS -w $INC -c $f -o $o &
done; wait
for f in $S/src/native/*.cpp $R/tools/native_test/smoke.cpp; do c++ -std=c++17 $FLAGS -Wall -Wextra $INC -c $f -o $(basename $f).o & done; wait
c++ $FLAGS *.o -o smoke && ./smoke

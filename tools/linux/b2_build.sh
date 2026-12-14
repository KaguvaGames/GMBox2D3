#!/bin/bash
# Builds libGMBox2D3.so on the Ubuntu VM, inside the 22.04 area (jammy), so it loads on 22.04 and newer.
cd ~/Github/GMBox2D3/source/GMBox2D3_gml/extensions/GMBox2D3/source || exit 1
rm -rf out
jammy cmake --preset linux-clang-x64-release 2>&1 | tail -5
jammy cmake --build --preset linux-clang-x64-release > ~/gmbox2d3_build.log 2>&1; echo "build exit $?"
grep -E "warning|error" ~/gmbox2d3_build.log | sort | uniq -c | head -30
tail -2 ~/gmbox2d3_build.log
ls -l ../*.so
ldd ../*.so
objdump -T ../*.so | grep -oE "(GLIBC|GLIBCXX|CXXABI)_[0-9.]+" | sort -Vu | tail -4
objdump -T ../*.so | grep -c "__EXT_NATIVE__"

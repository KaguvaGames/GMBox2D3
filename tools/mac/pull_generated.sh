#!/bin/bash
# Copies what extgen generated on the Mac (and the Mac/iOS binaries) back into this repo.
# Run it after every extgen run, before the next sync_to_mac.sh / sync_to_windowspc.sh: those send this repo's
# GMBox2D3.yy, which must be the one extgen patched.
set -e
cd "$(dirname "$0")/../../.."
E=GMBox2D3/source/GMBox2D3_gml/extensions/GMBox2D3
ssh macmini "cd ~/Github && tar cf - GMBox2D3/docs GMBox2D3/source/GMBox2D3_gml/scripts/GMBox2D3_API GMBox2D3/source/GMBox2D3_gml/scripts/ExtensionCore_api \
  $E/GMBox2D3.yy $E/injections $E/AndroidSource/Java $E/source/code_gen $E/source/cmake $E/source/CMakeLists.txt \
  $E/source/CMakePresets.json $E/source/extgen.schema.json $E/source/src/native/GMBox2D3_native.h \
  \$(ls -d $E/libGMBox2D3.dylib $E/iOSSourceFromMac 2>/dev/null)" | tar xf -

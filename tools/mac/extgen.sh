#!/bin/bash
# Regenerates the glue code after a change of the API (laptop): tools/make_spec.py -> Mac (extgen) -> back here.
set -e
cd "$(dirname "$0")/../.."
python tools/make_spec.py
bash tools/mac/sync_to_mac.sh
ssh macmini 'cd ~/Github/GMBox2D3/source/GMBox2D3_gml/extensions/GMBox2D3/source && ~/tools/extgen/extgen --config config.json'
bash tools/mac/pull_generated.sh
perl tools/patch_extcore_web.pl source/GMBox2D3_gml/scripts/ExtensionCore_api/ExtensionCore_api.gml
python tools/web/make_web.py --yy

#!/usr/bin/env bash
# Stable-DINO runs inside detrex (env detr_detrex): its project folder is copied into detrex/projects
set -eo pipefail
source "$(dirname "$0")/paths.sh"
[ -d "$UP/Stable-DINO" ] || git clone -q https://github.com/IDEA-Research/Stable-DINO "$UP/Stable-DINO"
git -C "$UP/Stable-DINO" checkout -q e3a5400e39d2ee8949b7133272213e7488303938
rm -rf "$UP/detrex/projects/stabledino"; cp -r "$UP/Stable-DINO/projects/stabledino" "$UP/detrex/projects/"
echo "SETUP_STABLEDINO_OK"

#!/bin/bash

BUILD_SCRIPT=$1
VERSION=$2

echo "[INFO] Generating pre-build inventory"

python3 ./gha-script/dependency_analysis.py \
    /home/tester/dependency_sbom_before.json

echo "[INFO] Running build script"

bash "$BUILD_SCRIPT" "$VERSION"

BUILD_STATUS=$?

echo "[INFO] Generating post-build inventory"

python3 ./gha-script/dependency_analysis.py \
    /home/tester/dependency_sbom_after.json

exit $BUILD_STATUS

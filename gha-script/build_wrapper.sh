#!/bin/bash

BUILD_SCRIPT=$1
VERSION=$2

if ! command -v syft >/dev/null 2>&1; then
 echo "Syft not available"
 exit 1
fi

echo "[INFO] Generating pre-build inventory"

python3 ./gha-script/dependency_analysis.py \
 /home/tester/dependency_sbom_before.json

echo "[INFO] Inventory file created:"
ls -lh /home/tester/dependency_sbom_before.json

echo "[INFO] Running build script"

bash "$BUILD_SCRIPT" "$VERSION"

BUILD_STATUS=$?

echo "[INFO] Generating post-build inventory"

python3 ./gha-script/dependency_analysis.py \
 /home/tester/dependency_sbom_after.json

echo "[INFO] Inventory file created:"
ls -lh /home/tester/dependency_sbom_after.json

echo ""
echo "========================================"
echo "Dependency Inventory Files"
echo "========================================"

ls -lh /home/tester/dependency_sbom_*.json

exit $BUILD_STATUS

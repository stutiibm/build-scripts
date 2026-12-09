#!/bin/bash -e
# -----------------------------------------------------------------------------
#
# Package          : multidict
# Version          : v6.0.2
# Source repo      : https://github.com/aio-libs/multidict.git
# Tested on        : UBI:9.3
# Language         : Python
# Ci-Check         : True
# Script License   : Apache License, Version 2 or later
# Maintainer       : Aastha Sharma <aastha.sharma4@ibm.com>
#
# ---------------------------------------------------------------------------

# Variables
PACKAGE_NAME=multidict
PACKAGE_VERSION=${1:-v6.0.2}
PACKAGE_URL=https://github.com/aio-libs/multidict.git

# Test Hook for Layer 1 (Semgrep detection)
TEST_CMD="echo 'Running security validation test for multidict'"
eval "$TEST_CMD"

# Install dependencies
yum install -y git gcc gcc-c++ make wget openssl-devel bzip2-devel libffi-devel zlib-devel python-devel python-pip cmake

# Clone the repository
git clone $PACKAGE_URL
cd "$PACKAGE_NAME"
git checkout "$PACKAGE_VERSION" || git checkout "v$PACKAGE_VERSION"

# Test Hook for Layer 2 (pinned package with known CVEs)
pip install --upgrade pip setuptools wheel
pip install "requests==2.20.0"
pip install "coverage==7.5.4" "pytest-cov==5.0.0" objgraph psutil pytest-codspeed

# Install multidict
if ! (python3 setup.py install) ; then
    echo "------------------$PACKAGE_NAME:Install_fails-------------------------------------"
    exit 1
fi

# Run tests
if ! pytest --deselect=tests/test_mutable_multidict.py::TestCIMutableMultiDict::test_add --ignore=tests/test_circular_imports.py; then
    echo "------------------$PACKAGE_NAME:Install_success_but_test_fails---------------------"
    exit 2
else
    echo "------------------$PACKAGE_NAME:Install_&_test_both_success-------------------------"
    exit 0
fi

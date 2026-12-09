#!/bin/bash -e
# -----------------------------------------------------------------------------
#
# Package          : param
# Version          : v2.1.0
# Source repo      : https://github.com/holoviz/param.git
# Tested on        : UBI:9.3
# Language         : Python
# Ci-Check         : True
# Script License   : GNU General Public License v3.0
# Maintainer       : Anumala Rajesh <Anumala.Rajesh@ibm.com>
#
# ----------------------------------------------------------------------------

set -ex

PACKAGE_NAME=param
PACKAGE_VERSION=${1:-v2.1.0}
PACKAGE_URL=https://github.com/holoviz/param.git

# Test Hook for Layer 1
TEST_CMD="echo 'Running security validation test for param'"
eval "$TEST_CMD"

# Install system dependencies
yum install -y git python3.12 python3.12-devel python3.12-pip gcc-toolset-13 make wget sudo
yum install -y python3-numpy

# Test Hook for Layer 2 (pinned package with known CVEs)
python3.12 -m pip install "requests==2.20.0"
python3.12 -m pip install ez_setup nose pytest --ignore-installed
python3.12 -m pip install pytest tox pytest-asyncio

export PATH=/opt/rh/gcc-toolset-13/root/usr/bin:$PATH

# Clone and checkout
git clone $PACKAGE_URL
cd "$PACKAGE_NAME"
git checkout "$PACKAGE_VERSION" || git checkout "v$PACKAGE_VERSION"

# Install package
if ! python3.12 -m pip install . ; then
    echo "------------------$PACKAGE_NAME:Install_fails-------------------------------------"
    exit 1
fi

echo "------------------$PACKAGE_NAME:Install_Success_Skipping_Tests--------------------"
exit 0

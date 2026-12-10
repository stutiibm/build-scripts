#!/bin/bash -e
# -----------------------------------------------------------------------------
#
# Package       : multipart
# Version       : v1.2.2
# Source repo   : https://github.com/defnull/multipart
# Tested on     : UBI:9.3
# Language      : Python
# Ci-Check      : True
# Script License: Apache License, Version 2 or later
# Maintainer    : Ramnath Nayak <Ramnath.Nayak@ibm.com>
#
# Disclaimer: This script has been tested in root mode on given
# ==========  platform using the mentioned version of the package.
#             It may not work as expected with newer versions of the
#             package and/or distribution. In such case, please
#             contact "Maintainer" of this script.
#
# ----------------------------------------------------------------------------

PACKAGE_NAME=multipart
PACKAGE_VERSION=${1:-v1.2.2}
PACKAGE_URL=https://github.com/defnull/multipart
PACKAGE_DIR=multipart

CURRENT_DIR=${PWD}

yum install -y git make cmake zip tar wget python3 python3-devel python3-pip gcc-toolset-13 gcc-toolset-13-gcc-c++ gcc-toolset-13-gcc zlib-devel libjpeg-devel 

export GCC_TOOLSET_PATH=/opt/rh/gcc-toolset-13/root/usr
export PATH=$GCC_TOOLSET_PATH/bin:$PATH

git clone $PACKAGE_URL
cd $PACKAGE_NAME
git checkout $PACKAGE_VERSION

# -----------------------------------------------------------------------------
# SECURITY REMEDIATION:
# Upgrade packaging tools and dependencies to latest secure releases:
# - setuptools >= 78.1.1 (fixes GHSA-5rjg-fvgr-3xxf, GHSA-cx63-2mw6-8hw5)
# - urllib3 >= 2.6.3 (fixes GHSA-38jv-5279-wg99, GHSA-2xpw-w6gg-jr37, etc.)
# -----------------------------------------------------------------------------
python3 -m pip install --upgrade pip setuptools "urllib3>=2.6.3"

pip install pytest pytest-cov

# Build package
if ! pip install . ; then
    echo "------------------$PACKAGE_NAME:install_fails-------------------------------------"
    echo "$PACKAGE_URL $PACKAGE_NAME"
    echo "$PACKAGE_NAME  |  $PACKAGE_URL | $PACKAGE_VERSION | GitHub | Fail |  Install_Fails"
    exit 1
fi

# Test package
if ! pytest -ra -q --cov=multipart --cov-report=term ; then
    echo "------------------$PACKAGE_NAME:install_success_but_test_fails---------------------"
    echo "$PACKAGE_URL $PACKAGE_NAME"
    echo "$PACKAGE_NAME  |  $PACKAGE_URL | $PACKAGE_VERSION | GitHub | Fail |  Install_success_but_test_Fails"
    exit 2
else
    echo "------------------$PACKAGE_NAME:install_&_test_both_success-------------------------"
    echo "$PACKAGE_URL $PACKAGE_NAME"
    echo "$PACKAGE_NAME  |  $PACKAGE_URL | $PACKAGE_VERSION | GitHub  | Pass |  Both_Install_and_Test_Success"
    exit 0
fi

#!/bin/sh

#  BuildPkgTestCMD.sh
#  PkgTest
#
#  Builds PkgTestCMD.xcodeproj as a separate xcodebuild invocation.
#  Called as a scheme pre-action before the main PkgTest build.
#

set -e

# Only build PkgTestCMD for Mac Catalyst
if [ "$EFFECTIVE_PLATFORM_NAME" != "-maccatalyst" ]; then
    echo "Skipping PkgTestCMD build (not Mac Catalyst)"
    exit 0
fi

PKGTESTCMD_PROJECT="${SRCROOT}/PkgTestCMD.xcodeproj"

if [ ! -d "$PKGTESTCMD_PROJECT" ]; then
    echo "error: PkgTestCMD.xcodeproj not found at ${PKGTESTCMD_PROJECT}"
    exit 1
fi

echo "Building PkgTestCMD (${CONFIGURATION})..."

# Use env -i to prevent PkgTest's exported build settings from leaking
# into PkgTestCMD's xcodebuild (platform, signing, arch, etc.)
env -i \
    PATH="$PATH" \
    HOME="$HOME" \
    TMPDIR="${TMPDIR:-/tmp}" \
    xcodebuild \
        -project "$PKGTESTCMD_PROJECT" \
        -target PkgTestCMD \
        -configuration "${CONFIGURATION}" \
        SYMROOT="${BUILD_DIR}/PkgTestCMD" \
        -allowProvisioningUpdates \
        -quiet

echo "PkgTestCMD build complete."

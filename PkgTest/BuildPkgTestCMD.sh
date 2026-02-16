#!/bin/sh

#  BuildPkgTestCMD.sh
#  PkgTest
#
#  Builds PkgTestCMD.xcodeproj as a separate xcodebuild invocation.
#  Called as a scheme pre-action before the main PkgTest build.
#
#  PkgTestCMD build products are placed under the parent's BUILD_DIR,
#  so Xcode's own "Clean Build Folder" handles cleanup automatically.
#

set -e

# Only build PkgTestCMD for Mac Catalyst
if [ "$EFFECTIVE_PLATFORM_NAME" != "-maccatalyst" ]; then
    echo "Skipping PkgTestCMD build (not Mac Catalyst)"
    exit 0
fi

# Nothing to do on clean — PkgTestCMD builds inside the parent's BUILD_DIR,
# which Xcode cleans automatically.
if [ "${ACTION}" = "clean" ]; then
    exit 0
fi

PKGTESTCMD_PROJECT="${SRCROOT}/PkgTestCMD.xcodeproj"
PKGTESTCMD_BUILD_DIR="${BUILD_DIR}/PkgTestCMD"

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
        SYMROOT="$PKGTESTCMD_BUILD_DIR" \
        OBJROOT="${PKGTESTCMD_BUILD_DIR}/Intermediates" \
        -allowProvisioningUpdates \
        -quiet

echo "PkgTestCMD build complete."

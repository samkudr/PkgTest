#!/bin/sh

#  CopyPkgTestCMD.sh
#  PkgTest
#
#  Copies the built PkgTestCMD binary into the app bundle at Contents/MacOS/PkgTestCMD.
#  Called as a Run Script build phase after Resources.
#

set -e

# Only copy PkgTestCMD for Mac Catalyst
if [ "$EFFECTIVE_PLATFORM_NAME" != "-maccatalyst" ]; then
    echo "Skipping PkgTestCMD copy (not Mac Catalyst)"
    exit 0
fi

PKGTESTCMD_BINARY="${BUILD_DIR}/PkgTestCMD/${CONFIGURATION}/PkgTestCMD"
DESTINATION="${BUILT_PRODUCTS_DIR}/${EXECUTABLE_FOLDER_PATH}/PkgTestCMD"

if [ ! -f "$PKGTESTCMD_BINARY" ]; then
    echo "error: PkgTestCMD binary not found at ${PKGTESTCMD_BINARY}"
    echo "Make sure BuildPkgTestCMD.sh ran successfully as a scheme pre-action."
    exit 1
fi

echo "Copying PkgTestCMD to ${DESTINATION}..."
cp "$PKGTESTCMD_BINARY" "$DESTINATION"
chmod +x "$DESTINATION"
echo "PkgTestCMD copied successfully."

#!/usr/bin/env bash
#
# Copyright (C) 2026 The YugenProject Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# Print the YugenProject end-of-build banner and build summary.
#
# Usage:
#   ascii_output.sh <zip_path> <version> <package_type> <release_type>
#                   <device> <maintainer> <build_time_seconds>

set -e

ZIP_PATH="${1:-${YUGEN_ZIP:-}}"
VERSION="${2:-${YUGEN_VERSION:-}}"
PACKAGE_TYPE="${3:-${YUGEN_PACKAGE_TYPE:-Unknown}}"
RELEASE_TYPE="${4:-${YUGEN_BUILD_TYPE:-Unknown}}"
DEVICE="${5:-${YUGEN_DEVICE:-Unknown}}"
MAINTAINER="${6:-${YUGEN_MAINTAINER:-Unknown}}"
BUILD_TIME_SECONDS="${7:-${YUGEN_BUILD_TIME:-0}}"

if [ -n "$ZIP_PATH" ]; then
    ZIP_NAME="$(basename "$ZIP_PATH")"
else
    ZIP_NAME="Unknown"
fi

if [ -n "$ZIP_PATH" ] && [ -f "$ZIP_PATH" ]; then
    ZIP_SIZE="$(du -h "$ZIP_PATH" | cut -f1)"
else
    ZIP_SIZE=""
fi

if [ "$BUILD_TIME_SECONDS" -gt 0 ] 2>/dev/null; then
    MINUTES=$((BUILD_TIME_SECONDS / 60))
    SECONDS_REMAINDER=$((BUILD_TIME_SECONDS % 60))
    if [ "$MINUTES" -gt 0 ]; then
        BUILD_TIME="${MINUTES}m ${SECONDS_REMAINDER}s"
    else
        BUILD_TIME="${SECONDS_REMAINDER}s"
    fi
else
    BUILD_TIME="${BUILD_TIME_SECONDS:-0}s"
fi

# =============================================================================
# YUGEN ASCII ART
# Paste the Yugen ASCII art between the cat command and EOF marker below.
# =============================================================================
cat <<'EOF'
__   __                       ____            _           _   
\ \ / /   _  __ _  ___ _ __  |  _ \ _ __ ___ (_) ___  ___| |_ 
 \ V / | | |/ _` |/ _ \ '_ \ | |_) | '__/ _ \| |/ _ \/ __| __|
  | || |_| | (_| |  __/ | | ||  __/| | | (_) | |  __/ (__| |_ 
  |_| \__,_|\__, |\___|_| |_||_|   |_|  \___// |\___|\___|\__|
            |___/                          |__/               

EOF
# =============================================================================
# END YUGEN ASCII ART
# =============================================================================

echo
echo "Project Yugen - Clean, Calm, Considered."
echo
echo "╭──────────────────────────────────────╮"
echo "│ 🚀 YugenProject Build Summary        │"
echo "╰──────────────────────────────────────╯"
echo
echo "ROM Name: YugenProject"
echo "Zip File: ${ZIP_NAME}"
echo "Version: ${VERSION:-Unknown}"
echo "Package Type: ${PACKAGE_TYPE:-Unknown}"
echo "Release Type: ${RELEASE_TYPE:-Unknown}"
echo "Device: ${DEVICE:-Unknown}"
echo "Maintainer: ${MAINTAINER:-Unknown}"
echo "File Size: ${ZIP_SIZE}"
echo "Build Time: ${BUILD_TIME}"
echo
echo "✅ Build completed successfully!"
if [ -n "$ZIP_PATH" ]; then
    echo "📦 Output: ${ZIP_PATH}"
fi

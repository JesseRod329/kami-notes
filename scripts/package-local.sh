#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT="$REPO_DIR/KAMINotes.xcodeproj"
SCHEME="KAMINotes"
DERIVED_DATA="$REPO_DIR/.build/DerivedData"
ARCHIVE_PATH="$REPO_DIR/.build/KAMINotes.xcarchive"
DIST_DIR="$REPO_DIR/dist"

mkdir -p "$DIST_DIR"

xcodegen generate --spec "$REPO_DIR/project.yml"

xcodebuild \
  -project "$PROJECT" \
  -scheme "$SCHEME" \
  -configuration Release \
  -destination 'platform=macOS' \
  -derivedDataPath "$DERIVED_DATA" \
  -archivePath "$ARCHIVE_PATH" \
  archive

APP_PATH="$ARCHIVE_PATH/Products/Applications/KAMINotes.app"
if [[ ! -d "$APP_PATH" ]]; then
  echo "error: expected app not found at $APP_PATH" >&2
  exit 1
fi

ZIP_PATH="$DIST_DIR/KAMINotes-local.zip"
rm -f "$ZIP_PATH"
/usr/bin/ditto -c -k --sequesterRsrc --keepParent "$APP_PATH" "$ZIP_PATH"

echo "Created local package: $ZIP_PATH"

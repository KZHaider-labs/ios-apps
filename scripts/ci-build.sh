#!/usr/bin/env bash
# Builds one app on a macOS CI machine (GitHub Actions or Codemagic).
# Usage: scripts/ci-build.sh <AppName>
#   1. generates the Xcode project with XcodeGen
#   2. builds the iPhone app for the iOS Simulator
#   3. builds the Mac app
#   4. runs the Mac unit tests if the app has a Tests/ folder
#   5. zips the simulator .app to apps/<AppName>/<AppName>-iOS-simulator.zip
set -euo pipefail

APP="${1:?Usage: scripts/ci-build.sh <AppName>}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/apps/$APP"

if ! command -v xcodegen >/dev/null 2>&1; then
  echo "::group::Install XcodeGen"
  brew install xcodegen
  echo "::endgroup::"
fi

xcodebuild -version

echo "==> Generating $APP.xcodeproj"
xcodegen generate

echo "==> Building $APP-iOS (iOS Simulator)"
xcodebuild build \
  -project "$APP.xcodeproj" \
  -scheme "$APP-iOS" \
  -configuration Debug \
  -destination 'generic/platform=iOS Simulator' \
  -derivedDataPath build \
  ONLY_ACTIVE_ARCH=NO \
  CODE_SIGNING_ALLOWED=NO

IOS_APP="build/Build/Products/Debug-iphonesimulator/$APP.app"
if [ -d Shared/Resources ]; then
  echo "==> Checking languages inside $APP.app"
  expected=$(ls -d Shared/Resources/*.lproj | xargs -n1 basename | sort)
  actual=$(ls -d "$IOS_APP"/*.lproj 2>/dev/null | xargs -n1 basename | sort || true)
  echo "Expected: $(echo $expected)"
  echo "In app:   $(echo $actual)"
  missing=$(comm -23 <(echo "$expected") <(echo "$actual"))
  if [ -n "$missing" ]; then
    echo "ERROR: languages missing from the app: $(echo $missing)"
    exit 1
  fi
fi

echo "==> Building $APP-macOS"
xcodebuild build \
  -project "$APP.xcodeproj" \
  -scheme "$APP-macOS" \
  -configuration Debug \
  -destination 'generic/platform=macOS' \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO

if [ -d Tests ]; then
  echo "==> Running $APP unit tests (Mac)"
  xcodebuild test \
    -project "$APP.xcodeproj" \
    -scheme "$APP-macOS" \
    -destination 'platform=macOS' \
    -derivedDataPath build \
    CODE_SIGNING_ALLOWED=NO
else
  echo "==> No Tests folder, skipping tests"
fi

echo "==> Packaging simulator build"
rm -f "$APP-iOS-simulator.zip"
ditto -c -k --sequesterRsrc --keepParent \
  "build/Build/Products/Debug-iphonesimulator/$APP.app" \
  "$APP-iOS-simulator.zip"

echo "==> Done: apps/$APP/$APP-iOS-simulator.zip"

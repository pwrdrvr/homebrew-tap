#!/usr/bin/env bash
set -euo pipefail
cask=${1:?cask token required}
candidate=${2:?candidate path required}
previous=${3:?previous version required}
token="pwrdrvr/tap/$cask"
test "$(sed -nE 's/^  version "([0-9]+\.[0-9]+\.[0-9]+(-prerelease\.3)?)"/\1/p' "Casks/$cask.rb")" = "$previous"
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1
export HOMEBREW_CURL_PATH="$PWD/scripts/ci-curl.py"
if brew trust --help >/dev/null 2>&1; then brew trust --cask "$token"; fi
verify_slices() {
  local executable=$1 url=$2 slices
  slices=$(lipo -archs "$executable")
  echo "$slices" | grep -qw "$(uname -m)"
  case "$url" in
    *-arm64.dmg) test "$slices" = arm64 ;;
    *-x64.dmg) test "$slices" = x86_64 ;;
    *-universal.dmg)
      echo "$slices" | grep -qw arm64
      echo "$slices" | grep -qw x86_64
      ;;
    *) echo "Unknown installer architecture: $url" >&2; return 1 ;;
  esac
  echo "Verified executable slices ($slices) for $url"
}
installed=false
cleanup() {
  if $installed; then brew uninstall --cask "$token"; fi
}
trap cleanup EXIT
brew install --cask "$token"
installed=true
previous_info=$(brew info --json=v2 --cask "$token")
appname=$(jq -er '[.casks[0].artifacts[] | select(.app) | .app[0]][0]' <<< "$previous_info")
previous_url=$(jq -er '.casks[0].url' <<< "$previous_info")
app="/Applications/$appname"
test "$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$app/Contents/Info.plist")" = "$previous"
verify_slices "$app/Contents/MacOS/${appname%.app}" "$previous_url"
cp "$candidate" "Casks/$cask.rb"
brew style "Casks/$cask.rb"
candidate_url=$(brew info --json=v2 --cask "$token" | jq -er '.casks[0].url')
# Release metadata verifies the URL; probing it would bypass artifact-only CI.
brew audit --cask --online --except=url_https_availability,github_prerelease_version,livecheck_version "$token"
brew upgrade --cask --greedy "$token"
target=$(sed -nE 's/^  version "([0-9]+\.[0-9]+\.[0-9]+(-prerelease\.3)?)"/\1/p' "$candidate")
case "$cask" in
  pwrgit) appname=PwrGit; bundle=com.pwrdrvr.pwrgit ;;
  pwrsnap) appname=PwrSnap; bundle=com.pwrdrvr.pwrsnap ;;
  pwragent) appname=PwrAgent; bundle=com.pwrdrvr.pwragent ;;
  *) exit 1 ;;
esac
app="/Applications/$appname.app"
test -d "$app"
test ! -L "$app"
test "$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$app/Contents/Info.plist")" = "$bundle"
test "$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$app/Contents/Info.plist")" = "$target"
test "$(/usr/libexec/PlistBuddy -c 'Print LSMinimumSystemVersion' "$app/Contents/Info.plist")" = "${MINIMUM_OS:?release minimum OS required}"
codesign --verify --deep --strict "$app"
codesign -dv --verbose=2 "$app" 2>&1 | grep -q 'TeamIdentifier=T44CNHC4UH'
spctl --assess --type execute --verbose=2 "$app"
xcrun stapler validate "$app"
verify_slices "$app/Contents/MacOS/$appname" "$candidate_url"
brew uninstall --cask "$token"
installed=false
test ! -e "$app"
# Fresh candidate installation reuses the same verified artifact cache.
brew install --cask "$token"
installed=true
test "$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$app/Contents/Info.plist")" = "$target"
brew uninstall --cask "$token"
installed=false
test ! -e "$app"
echo "Verified $appname $previous -> $target: artifact-backed install/upgrade, signature, notarization, architecture and uninstall"

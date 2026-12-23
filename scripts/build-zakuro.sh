#!/bin/sh
# Builds Zakuro with this repo's Dream Team patch, on Linux.
# Downloads fearkov/zakuro at the version the patch was made for, applies
# zakuro-patch/dream-team.patch and builds it. Run from the repo folder:
#   sh scripts/build-zakuro.sh
# Needs git, Rust 1.95 or newer (https://rustup.rs), a C compiler, clang, pkg-config
# and the ALSA and udev development files. On Debian and Ubuntu:
#   sudo apt install build-essential clang git pkg-config libasound2-dev libudev-dev
# The result is zakuro/target/release/zakuro. No game files are involved.
set -eu
tag=v0.2.33
repo=$(cd "$(dirname "$0")/.." && pwd)
patch="$repo/zakuro-patch/dream-team.patch"
zakuro="$repo/zakuro"

for tool in git cargo; do
    command -v "$tool" >/dev/null 2>&1 || { echo "MISSING: $tool. Install it first (see README.md)." >&2; exit 1; }
done

if [ ! -d "$zakuro" ]; then
    echo "Downloading Zakuro $tag..."
    git -c core.autocrlf=false clone --depth 1 --branch "$tag" https://github.com/fearkov/zakuro.git "$zakuro"
fi

cd "$zakuro"
if git apply --reverse --check "$patch" 2>/dev/null; then
    echo "The Dream Team patch is already applied."
else
    if ! git apply --check "$patch" 2>/dev/null; then
        # an older version of the patch: back to plain Zakuro first (the build cache in target stays)
        echo "Replacing an older Dream Team patch..."
        git checkout -- .
        git clean -fdq
        git apply --check "$patch" || { echo "The patch doesn't apply. Delete the zakuro folder and run this again." >&2; exit 1; }
    fi
    git apply "$patch"
    echo "Applied the Dream Team patch."
fi

echo "Building (the first time takes several minutes)..."
# shown in the log, the window's title and the menu
DREAM_TEAM_VERSION="$(tr -d '\r\n' < "$repo/VERSION")" cargo build --release -p zakuro
echo
echo "Done: $zakuro/target/release/zakuro"

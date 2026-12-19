#!/bin/sh
# Plays Mario & Luigi: Dream Team on Linux. BRING YOUR OWN GAME: your own decrypted dump.
#   ./play-dream-team.sh /path/to/dream-team.cia [/path/to/dream-team-update.cia]
# The first time, it recompiles the game into PC code (about 20 minutes). It uses gcc or
# clang if you have one, and otherwise downloads the free Zig compiler into Zakuro's own
# folder (nothing to install). After that it goes straight to playing.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
zakuro="$here/zakuro"
[ -x "$zakuro" ] || zakuro="$here/../zakuro/target/release/zakuro"
if [ $# -lt 1 ] || [ ! -f "$1" ]; then
    echo "Usage: $0 <your decrypted game (.cia/.3ds/.cci/.cxi)> [its decrypted update]" >&2
    exit 1
fi
game=$1
update=${2:-}
if [ -n "$update" ] && [ ! -f "$update" ]; then
    echo "No update file at $update" >&2
    exit 1
fi

# Dream Team's own settings, added once and left alone after, so changes made in Zakuro's menu stay
title=$("$zakuro" --title-id "$game" | tail -n 1)
# in a file of Dream Team's own (other Zakuro-based ports wrote over the shared settings.toml, #2), which starts as
# a copy of the shared one
config="${XDG_CONFIG_HOME:-$HOME/.config}/zakuro/dream-team-settings.toml"
# portable mode: a folder named portable next to zakuro keeps everything there, settings too
[ -d "$(dirname "$zakuro")/portable" ] && config="$(dirname "$zakuro")/portable/zakuro/dream-team-settings.toml"
shared="$(dirname "$config")/settings.toml"
[ ! -f "$config" ] && [ -f "$shared" ] && cp "$shared" "$config"
if ! grep -q "^\[per_game\.$title\]" "$config" 2>/dev/null; then
    mkdir -p "$(dirname "$config")"
    printf '\n[per_game.%s]\nresolution = 5\nlanguage = "english"\nlayout = "top_only"\ntop_shape = "wide16x9"\nsmart_layout = true\n' "$title" >> "$config"
    echo "Dream Team set to: smart 16:9 widescreen, 5x resolution, English."
fi

# recompiles only when needed: it skips the build when it was already made from the same files
if [ -n "$update" ]; then
    "$zakuro" --recompile "$game" "$update" --download-compiler
    exec "$zakuro" --fullscreen "--update=$update" "$game"
else
    "$zakuro" --recompile "$game" --download-compiler
    exec "$zakuro" --fullscreen "$game"
fi

#!/bin/sh
# Builds the watcher and starts it in the background, the one it started before stopped:
#   sh start.sh --repo owner/name [--dir DIR] [--label LABEL] [--every MINUTES]
cd "$(dirname "$0")" || exit 1
command -v summon > /dev/null || PATH="$HOME/.baal/bin:$PATH"
summon build bloodwatch --release || exit 1
target/release/bloodwatch "$@" --once || exit 1
if [ -f watch.pid ]; then
    old=$(readlink "/proc/$(cat watch.pid)/exe" 2> /dev/null)
    [ "${old% (deleted)}" = "$PWD/target/release/bloodwatch" ] && kill "$(cat watch.pid)"
fi
nohup nice -n 19 target/release/bloodwatch "$@" >> watch.log 2>&1 < /dev/null &
echo $! > watch.pid

#!/bin/bash
# Wait for the compaction study's third repetition, then run its fourth and the cache study's third fresh repetition.
H="${HARNESS_DIR:-$(cd "$(dirname "$0")" && pwd)}"
COMPACTION_DIR="${COMPACTION_DIR:-$H/../../../../early-vs-late-compaction}"
CACHE_DIR="${CACHE_DIR:-$H/../../../../agent-cache-resumed-vs-fresh}"
while pgrep -f "chain.sh $COMPACTION_DIR .* 3" >/dev/null; do sleep 10; done
[ -e "$H/QUOTA_HIT" ] && exit 0
cd "$COMPACTION_DIR" && REPS=4 setsid nohup scripts/run_chains.sh >/dev/null 2>&1 < /dev/null &
FRESH=1 "$H/chain.sh" "$CACHE_DIR" fresh 3 >> "$CACHE_DIR/results/chain.log" 2>&1

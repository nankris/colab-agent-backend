#!/bin/bash
# driver.sh JOBS_FILE PARALLEL LOG : each line of JOBS_FILE = arguments to run_one.py (local harness copy)
# Optional CLI environment setup; otherwise use the current PATH.
if [ -n "${CLI_SETUP_SCRIPT:-}" ]; then source "$CLI_SETUP_SCRIPT"; fi
export STUDY_DIR=$(cd "$(dirname "$0")/.." && pwd)
export H=$(cd "$(dirname "$0")/harness" && pwd)
JOBS=$1; P=${2:-3}; LOG=${3:-$JOBS.log}
echo "start $(date -u +%s) jobs=$(grep -vc '^#' $JOBS) P=$P" >> $LOG
grep -v '^#' "$JOBS" | grep -v '^$' | xargs -d '\n' -P "$P" -n 1 bash -c '[ -e "$H/QUOTA_HIT" ] && exit 0; eval "python3 $H/run_one.py $1"' _ >> $LOG 2>&1
echo "done $(date -u +%s)" >> $LOG

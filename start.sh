#!/usr/bin/env bash
# Usage: ./start.sh [restart] [extra TensorFold serve flags]
set -euo pipefail
source "$(dirname "$0")/scripts/common.sh"
check_recipe
copy_env
protect_route
for arg in "$@"; do
  case "$arg" in --host*|--port*|--name*|--memory*|--no-memory*) fail "Protected serve argument: $arg";; esac
done
export MEM_CHECK=1
# Never lower the upstream estimate; reject an externally supplied replacement.
export MEM_NEED_GIB=''
if [[ ${DRY_RUN:-0} != 1 ]]; then
  [[ -r /proc/meminfo ]] || fail 'Run on the Spark (Linux).'
  awk '/^MemAvailable:/ {ok = $2 >= 41943040} END {exit !ok}' /proc/meminfo ||
    fail 'Need at least 40 GiB MemAvailable before launching. Leave ornith running and schedule a maintenance window.'
fi
exec "$RECIPE_DIR/start.sh" "$@"

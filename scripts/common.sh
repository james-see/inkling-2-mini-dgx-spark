#!/usr/bin/env bash
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
RECIPE_DIR=${RECIPE_DIR:-$ROOT/.recipe}
RECIPE_REV=fa47a7e065de169688586a31c24e97284dd3bedd
RECIPE_URL=https://github.com/MiaAI-Lab/Inkling-2-Mini-DGX-Spark-TensorFold.git
fail() { printf '%s\n' "$*" >&2; exit 1; }
check_recipe() {
  [[ -x "$RECIPE_DIR/start.sh" && $(git -C "$RECIPE_DIR" rev-parse HEAD) == "$RECIPE_REV" ]] || fail 'Run ./build.sh first.'
  git -C "$RECIPE_DIR" diff --quiet HEAD -- || fail 'Pinned recipe has tracked changes; use a clean checkout.'
}
copy_env() {
  local cfg=$ROOT/.env
  [[ -f "$cfg" ]] || cfg=$ROOT/.env.example
  (umask 077; t=$(mktemp "$RECIPE_DIR/.env.XXXXXX"); trap 'rm -f "$t"' EXIT; cp "$cfg" "$t"; mv "$t" "$RECIPE_DIR/.env")
}
protect_route() {
  # Resolve the exact same settings upstream will use, including shell overrides.
  (cd "$RECIPE_DIR"; source scripts/config.sh
   [[ "$HOST" == 127.0.0.1 && "$PORT" == 8002 && "$CONTAINER_NAME" == james-see-inkling2-mini && "$SERVED_NAME" == inkling-2-mini && "$RERISKED" == 0 ]]) || fail 'Keep the test route at 127.0.0.1:8002, container james-see-inkling2-mini, model inkling-2-mini, official checkpoint only.'
}

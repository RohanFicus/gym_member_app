#!/usr/bin/env bash
set -euo pipefail

if [[ -f "config.json" ]]; then
  flutter build web --release --no-tree-shake-icons --dart-define-from-file=config.json
elif [[ -n "${SUPABASE_URL:-}" && -n "${SUPABASE_ANON_KEY:-}" ]]; then
  flutter build web --release --no-tree-shake-icons \
    --dart-define="SUPABASE_URL=${SUPABASE_URL}" \
    --dart-define="SUPABASE_ANON_KEY=${SUPABASE_ANON_KEY}"
else
  echo "Provide config.json or SUPABASE_URL + SUPABASE_ANON_KEY environment variables." >&2
  exit 1
fi

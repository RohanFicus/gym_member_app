#!/usr/bin/env bash
set -euo pipefail

sanitize_var() {
  local v="$1"
  v="${v#"${v%%[![:space:]]*}"}"
  v="${v%"${v##*[![:space:]]}"}"
  if [[ ${#v} -ge 2 && ( ( "${v:0:1}" == '"' && "${v: -1}" == '"' ) || ( "${v:0:1}" == "'" && "${v: -1}" == "'" ) ) ]]; then
    v="${v:1:${#v}-2}"
    v="${v#"${v%%[![:space:]]*}"}"
    v="${v%"${v##*[![:space:]]}"}"
  fi
  printf '%s' "$v"
}

SUPABASE_URL="$(sanitize_var "${SUPABASE_URL:-}")"
SUPABASE_ANON_KEY="$(sanitize_var "${SUPABASE_ANON_KEY:-}")"

: "${SUPABASE_URL:?Missing SUPABASE_URL. Add it in Vercel Project Settings -> Environment Variables.}"
: "${SUPABASE_ANON_KEY:?Missing SUPABASE_ANON_KEY. Add it in Vercel Project Settings -> Environment Variables.}"

echo "Supabase config check: SUPABASE_URL len=${#SUPABASE_URL}, SUPABASE_ANON_KEY len=${#SUPABASE_ANON_KEY}"

FLUTTER_VERSION="${FLUTTER_VERSION:-3.38.5}"
FLUTTER_DIR="/tmp/flutter-${FLUTTER_VERSION}"

if [[ ! -x "${FLUTTER_DIR}/bin/flutter" ]]; then
  rm -rf "${FLUTTER_DIR}"
  git clone --depth 1 --branch "${FLUTTER_VERSION}" https://github.com/flutter/flutter.git "${FLUTTER_DIR}"
fi

export PATH="${FLUTTER_DIR}/bin:${PATH}"
git config --global --add safe.directory "${FLUTTER_DIR}" || true

flutter --suppress-analytics --version
flutter --suppress-analytics config --enable-web
flutter --suppress-analytics pub get
flutter --suppress-analytics build web --release --no-tree-shake-icons \
  --dart-define="SUPABASE_URL=${SUPABASE_URL}" \
  --dart-define="SUPABASE_ANON_KEY=${SUPABASE_ANON_KEY}"

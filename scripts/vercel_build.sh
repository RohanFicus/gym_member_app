#!/usr/bin/env bash
set -euo pipefail

: "${SUPABASE_URL:?Missing SUPABASE_URL. Add it in Vercel Project Settings -> Environment Variables.}"
: "${SUPABASE_ANON_KEY:?Missing SUPABASE_ANON_KEY. Add it in Vercel Project Settings -> Environment Variables.}"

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

#!/usr/bin/env bash
set -euo pipefail

# Install dependencies and create a production build
bun install
bun run build

# Deploy when the Vercel CLI is available and authenticated
if command -v vercel >/dev/null 2>&1; then
  vercel deploy --prod
else
  printf '%s\n' "Build complete. Install the Vercel CLI to deploy: bun add -g vercel"
fi

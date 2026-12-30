#!/usr/bin/env bash
# Credential-free setup: installs exactly what package-lock.json records.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo "node $(node --version) (hosted builds use $(tr -d '[:space:]' < .node-version)), npm $(npm --version)"
node -e '
const [major, minor] = process.versions.node.split(".").map(Number);
if (!((major === 20 && minor >= 19) || (major === 22 && minor >= 12) || major > 22)) {
  console.error("Vite needs Node ^20.19.0 or >=22.12.0");
  process.exit(1);
}'
npm ci --no-audit --no-fund

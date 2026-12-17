#!/usr/bin/env bash
set -euo pipefail
out="evidence/$(date -u +%Y%m%dT%H%M%SZ)-mp"; mkdir -p "$out"
cp manifest.yaml "$out/"; sha256sum "$out"/* > "$out/SHA256SUMS" || true
echo "$out"

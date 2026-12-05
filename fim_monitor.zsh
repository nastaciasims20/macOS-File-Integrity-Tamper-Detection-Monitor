#!/bin/zsh
TARGET=~/security-labs/sec_check.zsh
BASELINE=~/fim-lab/baseline.sha256

if [[ ! -f "$BASELINE" ]]; then
  shasum -a 256 "$TARGET" > "$BASELINE"
  echo "[INIT] Baseline SHA-256 fingerprint saved:"
  cat "$BASELINE"
else
  echo "[SCAN] Verifying file integrity against baseline..."
  shasum -a 256 -c "$BASELINE"
fi

# macOS File Integrity Monitor (FIM)

A lightweight Zsh script that detects unauthorized file modifications using SHA-256 cryptographic hashing.

## How It Works
1. **Baseline Generation:** Computes and stores a known-good SHA-256 hash (`baseline.sha256`) of a critical target file.
2. **Tamper Detection:** Re-hashes the target file on subsequent runs and compares it against the baseline to flag unauthorized changes.

## Usage
```bash
chmod +x fim_monitor.zsh
./fim_monitor.zsh
```

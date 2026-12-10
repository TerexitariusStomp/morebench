#!/bin/bash
set -euo pipefail
SOL="$(cd "$(dirname "$0")" && pwd)"
cp "$SOL/reference/oracle.py" /app/policy.py
echo "reference life-capacity policy installed"

#!/usr/bin/env sh
set -eu
sock="${1:?socket required}"
cap="${2:-50}"
lines=$(nc -U "$sock" | head -n "$cap" | wc -l | tr -d ' ')
sum=$(nc -U "$sock" | head -n "$cap" | sha256sum | cut -d' ' -f1)
printf '{"lines":%s,"cap":%s,"sha256":"%s"}\n' "$lines" "$cap" "$sum"
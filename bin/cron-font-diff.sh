#!/bin/sh
set -eu
old_tab="${CRON_OLD:-}"
new_tab="${CRON_NEW:-}"
[ -n "$old_tab" ] && [ -n "$new_tab" ] || exit 2
tmp_a=$(mktemp)
tmp_b=$(mktemp)
trap 'rm -f "$tmp_a" "$tmp_b"' EXIT
printf '%s\n' "$old_tab" > "$tmp_a"
printf '%s\n' "$new_tab" > "$tmp_b"
diff -u "$tmp_a" "$tmp_b"
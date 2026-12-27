#!/usr/bin/env sh
set -eu
file="${1:?path required}"
count=0
while IFS= read -r line; do
  case "$line" in *upgradable*) count=$((count + 1)) ;; esac
done < "$file"
printf '# TYPE apt_upgradable_total gauge\napt_upgradable_total %d\n' "$count"
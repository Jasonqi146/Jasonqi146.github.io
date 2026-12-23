#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p _drafts

# Post URLs include the year and slug, so avoid reusing either a draft or a published slug.
today=$(date +%Y-%m-%d)
number=1
while compgen -G "_drafts/*-note-$number.md" >/dev/null || compgen -G "_posts/${today:0:4}-*-note-$number.md" >/dev/null; do
  number=$((number + 1))
done
draft="$PWD/_drafts/$today-note-$number.md"
set -o noclobber
printf '# 标题\n\n' > "$draft"
printf '%s\n' "$draft"

if command -v code >/dev/null; then
  code "$draft"
elif [[ -d /Applications/Cursor.app ]]; then
  open -a Cursor "$draft"
else
  open -t "$draft"
fi

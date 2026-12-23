#!/usr/bin/env bash
# Builds both packages from the single source in skill/romeo-juliet-quote-quiz/.
#   dist/romeo-juliet-quote-quiz.zip  Claude skill, ready to upload
#   dist/chatgpt-instructions.md      paste into a custom GPT's Instructions box
#   dist/quotes.md                    upload to the custom GPT as a knowledge file
set -euo pipefail
cd "$(dirname "$0")"

name=romeo-juliet-quote-quiz
src="skill/$name"
mkdir -p dist
rm -f "dist/$name.zip"

(cd skill && zip -qrX "../dist/$name.zip" "$name")

# ChatGPT instructions are the skill body without the YAML front matter.
awk 'BEGIN{n=0} /^---$/ && n<2 {n++; next} n>=2' "$src/SKILL.md" \
  | sed '/./,$!d' > dist/chatgpt-instructions.md
cp "$src/quotes.md" dist/quotes.md

chars=$(wc -m < dist/chatgpt-instructions.md)
echo "chatgpt-instructions.md: $chars characters (custom GPT limit is 8000)"
if [ "$chars" -gt 8000 ]; then
  echo "error: instructions exceed the custom GPT limit" >&2
  exit 1
fi

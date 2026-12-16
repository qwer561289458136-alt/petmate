#!/bin/sh
# zip에는 링크(symlink)를 담을 수 없어서 symlinks.tsv에 목록으로 남겼어요. 리눅스(파이)에서 이 스크립트로 다시 만들 수 있어요.
cd "$(dirname "$0")" || exit 1
tab="$(printf '\t')"
n=0
while IFS="$tab" read -r path target; do
  { [ -e "$path" ] || [ -L "$path" ]; } && continue
  mkdir -p "$(dirname "$path")" && ln -s "$target" "$path" && n=$((n+1))
done < symlinks.tsv
echo "만든 링크: $n"

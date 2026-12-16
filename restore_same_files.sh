#!/bin/sh
# 같은 내용이라 한 번만 올린 파일을 원래 자리에 다시 만들어요. zip을 모두 이 폴더에 푼 뒤 실행하세요.
cd "$(dirname "$0")" || exit 1
made=0
tab="$(printf '\t')"
while IFS="$tab" read -r dup kept; do
  [ -e "$dup" ] && continue
  [ -e "$kept" ] || continue
  mkdir -p "$(dirname "$dup")" && cp -p "$kept" "$dup" && made=$((made+1))
done < same_files.tsv
echo "다시 만든 파일: $made"

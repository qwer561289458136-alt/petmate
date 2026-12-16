#!/bin/sh
# 나뉜 zip 조각(이름.zip.001, .002 …)을 하나로 합치고 SHA-256을 확인해요.
cd "$(dirname "$0")" || exit 1
for first in *.zip.001; do
  [ -e "$first" ] || continue
  name="${first%.001}"
  cat "$name".[0-9][0-9][0-9] > "$name"
  echo "$name 만듦"
done
[ -f split_zips.sha256 ] && sha256sum -c split_zips.sha256

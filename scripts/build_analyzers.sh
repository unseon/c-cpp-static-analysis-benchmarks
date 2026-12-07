#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

build_ikos() {
  local archive=.cache/ikos-3.5.tar.gz
  local revision=1d98c65d282554ffb6997dba67b0f8e41e22e169
  local sha=bdaafd75caec646bd8f5be4555b6edf81a4373a2ea786e96f6364bc9ca1136c0
  mkdir -p .cache
  if [[ ! -f "$archive" ]]; then
    local download
    download=$(mktemp .cache/ikos.XXXXXX)
    if ! curl --fail --location --retry 3 \
      "https://codeload.github.com/NASA-SW-VnV/ikos/tar.gz/$revision" --output "$download"; then
      rm -f -- "$download"
      return 1
    fi
    if ! printf '%s  %s\n' "$sha" "$download" | sha256sum -c -; then
      rm -f -- "$download"
      return 1
    fi
    mv -- "$download" "$archive"
  fi
  printf '%s  %s\n' "$sha" "$archive" | sha256sum -c -
  docker build --target ikos -t static-bench-ikos .
}

if [[ $# == 0 ]]; then
  set -- clang frama-c ikos
fi

for tool in "$@"; do
  case "$tool" in
    clang|frama-c) docker build --target "$tool" -t "static-bench-$tool" . ;;
    ikos) build_ikos ;;
    *) printf 'Unknown analyzer: %s\n' "$tool" >&2; exit 64 ;;
  esac
done

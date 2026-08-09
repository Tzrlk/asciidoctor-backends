#!/usr/bin/env bash

function package() {
  engine="$(basename "$(dirname "${1}")")"
  backend="$(basename "${1}")"
  tar --create --gzip \
    --file="${engine}-${backend}.tar.gz" \
    --directory="${1}" \
    .
}

export -f package

find . \
  -mindepth 2 -maxdepth 2 \
  -type d \
  -not -wholename './test/*' \
  -not -wholename './.*' \
  -exec bash -c 'package "{}"' ';'

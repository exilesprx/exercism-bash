#!/usr/bin/env bash

main() {
  word="$*"
  for ((i = "${#word}"; i >= 0; i--)); do
    echo -n "${word:i:1}"
  done
}

main "$@"

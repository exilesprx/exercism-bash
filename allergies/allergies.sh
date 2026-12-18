#!/usr/bin/env bash

main() {
  local allergies="$1"
  local action="$2"
  local allergen="$3"
  local -a items=(
    eggs
    peanuts
    shellfish
    strawberries
    tomatoes
    chocolate
    pollen
    cats
  )

  if [[ "$action" == "allergic_to" ]]; then
    local key
    for key in "${!items[@]}"; do
      local value="${items[$key]}"
      local mask=$((1 << "$key"))

      if [[ "$allergen" == "$value" && $(("$mask" & "$allergies")) == "$mask" ]]; then
        echo -n "true"
        exit 0
      fi
    done
    echo -n "false"
    exit 0
  elif [[ "$action" == "list" ]]; then

    local -a list
    local key
    for key in "${!items[@]}"; do
      local value="${items[$key]}"
      local mask=$((1 << "$key"))

      if [[ $(("$mask" & "$allergies")) == "$mask" ]]; then
        list+=("$value")
      fi
    done
    echo -n "${list[*]}"
    exit 0
  fi
}

main "$@"

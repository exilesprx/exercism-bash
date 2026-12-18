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
    for i in "${!items[@]}"; do

      local value=$((1 << "$i"))
      if [[ "$allergen" == "${items[$i]}" && $(("$value" & "$allergies")) == "$value" ]]; then
        echo -n "true"
        exit 0
      fi
    done
    echo -n "false"
    exit 0
  elif [[ "$action" == "list" ]]; then

    local -a list
    for i in "${!items[@]}"; do
      local value=$((1 << "$i"))
      if [[ $(("$value" & "$allergies")) == "$value" ]]; then
        list+=("${items[$i]}")
      fi
    done
    echo -n "${list[@]}"
    exit 0
  fi
}

main "$@"

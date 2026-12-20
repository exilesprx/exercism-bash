#!/usr/bin/env bash
# shellcheck disable=SC2034

shopping_list_file=$1
awk 'NR == 1 { print $0}' "$shopping_list_file"
echo ""
wc -l "$shopping_list_file"
echo ""
echo "The substitution for buttermilk is    regular milk"

#!/usr/bin/env bash

minutes=${1:-0}
layers=${2:-1}
oven_time=40
minutes_per_layer=2
prep_time=$(( minutes_per_layer * layers ))

echo "Expected minutes in oven: $oven_time"
echo "Remaining minutes in oven: $((oven_time - minutes))"
echo "Preparation time in minutes: $prep_time"
echo "Total time in minutes: $(( minutes + prep_time ))"

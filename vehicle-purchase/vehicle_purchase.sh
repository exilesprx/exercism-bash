#!/usr/bin/env bash

kind_of_vehicle="$1"
first_vehicle="$2"
second_vehicle="$3"
original_price="$4"
vehicle_age="$5"

case "$kind_of_vehicle" in
  car)
    needs_license="yes"
    ;;
  truck)
    needs_license="yes"
    ;;
  *)
    needs_license="no"
    ;;
esac
echo "License needed for $kind_of_vehicle: $needs_license"

if [[ "$first_vehicle" < "$second_vehicle" ]]; then
  echo "$first_vehicle is clearly the better choice."
else
  echo "$second_vehicle is clearly the better choice."
fi

if [[ "$vehicle_age" -lt 3 ]]; then
  estimated_price=$((original_price * 80 / 100))
elif [[ "$vehicle_age" -gt 10 ]]; then
  estimated_price=$((original_price * 50 / 100))
elif [[ "$vehicle_age" -ge 3 && "$vehicle_age" -le 10 ]]; then
  estimated_price=$((original_price * 70 / 100))
fi
echo "Estimated price: $estimated_price"

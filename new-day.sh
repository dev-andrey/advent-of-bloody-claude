#!/bin/sh
# usage: ./new-day.sh DAY [YEAR]     creates yYEAR/dDD from template/
set -eu
cd "$(dirname "$0")"
case "${1:-}" in ''|*[!0-9]*) echo "usage: $0 DAY [YEAR]" >&2; exit 2 ;; esac
case "${2:-2026}" in *[!0-9]*) echo "usage: $0 DAY [YEAR]" >&2; exit 2 ;; esac
day=${1#0}; day=${day:-0}; year=${2:-2026}
dd=$(printf '%02d' "$day")
dir="y$year/d$dd"
if [ -e "$dir" ]; then echo "$dir already exists" >&2; exit 1; fi
mkdir -p "$dir" "inputs/$year"
fill() { sed -e "s/@YEAR@/$year/g" -e "s/@DAY@/$day/g" -e "s/@DD@/$dd/g" "$1" > "$2"; }
fill template/day.blood.txt "$dir/d$dd.blood"
fill template/day_tests.blood.txt "$dir/d${dd}_tests.blood"
echo "created $dir"
echo "next: save the sample as inputs/$year/$dd-sample.txt and your input as inputs/$year/$dd.txt, then"
echo "  blood test $dir/d$dd.blood"
echo "  blood run aoc.y$year.d$dd.main"

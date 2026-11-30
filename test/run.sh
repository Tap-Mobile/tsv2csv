#!/bin/sh
# Runs every test/cases/*.txt through tsv2table --print and compares with the
# matching .expected.tsv (and .expected.html when present). Never touches the
# clipboard. Exit code is the number of failures.
cd "$(dirname "$0")/.." || exit 1
fail=0
for input in test/cases/*.txt; do
  base="${input%.txt}"
  for kind in tsv html; do
    expected="$base.expected.$kind"
    [ -f "$expected" ] || continue
    flag=--print; [ "$kind" = html ] && flag=--html
    if ./tsv2table "$flag" "$input" | diff -u "$expected" - >/dev/null; then
      echo "ok    $(basename "$base") ($kind)"
    else
      echo "FAIL  $(basename "$base") ($kind)"
      ./tsv2table "$flag" "$input" | diff -u "$expected" - | sed 's/^/      /'
      fail=$((fail + 1))
    fi
  done
done
[ "$fail" -eq 0 ] && echo "all passed"
exit "$fail"

#!/bin/sh
# Plain shell tests, no network, no dependencies beyond sh and awk.
cd "$(dirname "$0")/.." || exit 1
fail=0
expect() { # name expected actual
  if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1 (expected $2, got $3)"; fail=1; fi
}
count() { ./pick.sh "$@" | tail -1; }

expect "interface collection" "3 match" "$(count --collection interface)"
expect "daily and under 100" "4 match" "$(count --refresh daily --max-price 100)"
expect "beyond reporting" "4 match" "$(count --beyond-reporting)"
expect "six or more engines" "3 match" "$(count --min-engines 6)"
expect "no match is reported" "0 match" "$(count --collection api)"
expect "profound has no price so max price drops it" "0" "$(./pick.sh --max-price 1000 | grep -c Profound)"
expect "first row is the cheapest" "Allmond" "$(./pick.sh | sed -n 2p | awk '{print $1}')"

./pick.sh --bogus >/dev/null 2>&1; expect "unknown option exits 2" "2" "$?"
./pick.sh --sort nonsense >/dev/null 2>&1; expect "bad sort exits 2" "2" "$?"
./render.sh --check >/dev/null 2>&1; expect "README tables match tools.csv" "0" "$?"

sh validate.sh >/dev/null 2>&1; expect "schema validation passes" "0" "$?"
expect "json output has one object per match" "4" "$(./pick.sh --refresh daily --max-price 100 --format json | grep -c "id")"
expect "empty json is []" "[]" "$(./pick.sh --collection api --format json)"
expect "csv header" "id,price,currency,engines,collection,refresh,action" "$(./pick.sh --format csv | head -1)"
./pick.sh --format xml >/dev/null 2>&1; expect "bad format exits 2" "2" "$?"

rows=$(awk 'END{print NR-1}' tools.csv)
bad=$(awk -F, 'NR>1 && NF != 14 {print NR}' tools.csv | wc -l | tr -d ' ')
expect "every csv row has 14 fields" "0" "$bad"
expect "ten tools in the dataset" "10" "$rows"
exit $fail

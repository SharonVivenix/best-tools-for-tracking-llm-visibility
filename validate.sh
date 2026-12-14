#!/bin/sh
# Schema check for tools.csv. Exit 0 when clean, 1 with one line per problem.
cd "$(dirname "$0")" || exit 1
awk -F, '
BEGIN { n = split("id name url price currency engines engines_note collection refresh unit allowance action trial checked", want, " ") }
NR == 1 { for (i = 1; i <= n; i++) if ($i != want[i]) { printf "header field %d is %s, expected %s\n", i, $i, want[i]; bad = 1 } next }
NF != 14 { printf "line %d has %d fields, expected 14\n", NR, NF; bad = 1; next }
$1 in seen { printf "line %d duplicate id %s\n", NR, $1; bad = 1 }
{ seen[$1] = 1 }
$3 !~ /^https:\/\// { printf "line %d url must start with https://\n", NR; bad = 1 }
$4 != "" && $4 !~ /^[0-9]+$/ { printf "line %d price must be a whole number or empty\n", NR; bad = 1 }
$4 != "" && $5 == "" { printf "line %d has a price but no currency\n", NR; bad = 1 }
$6 != "" && $6 !~ /^[0-9]+$/ { printf "line %d engines must be a whole number or empty\n", NR; bad = 1 }
$8 !~ /^(interface|api|mixed|unpublished)$/ { printf "line %d bad collection %s\n", NR, $8; bad = 1 }
$9 !~ /^(daily|weekly|on demand|unpublished)$/ { printf "line %d bad refresh %s\n", NR, $9; bad = 1 }
$12 !~ /^(report|briefs|content|execution|crawler|data)$/ { printf "line %d bad action %s\n", NR, $12; bad = 1 }
END { exit bad }' tools.csv && echo "tools.csv ok"

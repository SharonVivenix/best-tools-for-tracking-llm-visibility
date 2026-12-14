#!/bin/sh
# tools.csv -> the two tables in README.md, between the TABLE markers.
#   ./render.sh          print both tables
#   ./render.sh --write  rewrite the blocks inside README.md
#   ./render.sh --check  exit 1 when README.md is stale
set -e
here=$(dirname "$0")
csv="$here/tools.csv"
readme="$here/README.md"

table() {
awk -F, -v which="$1" '
function nice_collect(v) { return v=="interface" ? "Live chat interface" : v=="api" ? "Model API" : v=="mixed" ? "Labelled per engine" : "Not published" }
function nice_refresh(v) { return v=="unpublished" ? "Not published" : v=="on demand" ? "On demand" : toupper(substr(v,1,1)) substr(v,2) }
function nice_action(v) {
  return v=="report" ? "Reporting only" : v=="briefs" ? "Briefs and opportunity lists" : v=="content" ? "Generates content" :
         v=="execution" ? "Publishing and outreach" : v=="crawler" ? "Reporting plus a crawler layer" : "Raw data, the caller builds the rest"
}
BEGIN {
  if (which == "a") { print "| Tool | Entry price per month | Engines at entry | Billing unit and allowance | Trial |"; print "| --- | --- | --- | --- | --- |" }
  else { print "| Tool | How answers are collected | Refresh | After the report |"; print "| --- | --- | --- | --- |" }
}
NR == 1 { next }
{
  link = "[" $2 "](" $3 ")"
  if (which == "a") {
    p = ($4 == "") ? "No public price" : $5 $4
    e = ($6 == "") ? "Not published" : $6
    if ($7 != "") e = e " (" $7 ")"
    printf "| %s | %s | %s | %s | %s |\n", link, p, e, $11, $13
  } else {
    printf "| %s | %s | %s | %s |\n", link, nice_collect($8), nice_refresh($9), nice_action($12)
  }
}' "$csv"
}

if [ "$1" = "" ]; then table a; echo; table b; exit 0; fi

splice() { # file marker newcontent
  awk -v m="$2" -v f="$3" '
    $0 ~ "<!-- " m ":START -->" { print; while ((getline line < f) > 0) print line; skip=1; next }
    $0 ~ "<!-- " m ":END -->" { skip=0 }
    !skip { print }' "$1"
}
tmp=$(mktemp -d)
table a > "$tmp/a"; table b > "$tmp/b"
splice "$readme" TABLE_A "$tmp/a" > "$tmp/r1"
splice "$tmp/r1" TABLE_B "$tmp/b" > "$tmp/r2"
case "$1" in
  --write) cp "$tmp/r2" "$readme"; echo "README.md updated" ;;
  --check) if diff -u "$readme" "$tmp/r2" >/dev/null; then echo "README tables match tools.csv"; else echo "README tables are stale, run ./render.sh --write" >&2; diff -u "$readme" "$tmp/r2" | head -20 >&2; rm -rf "$tmp"; exit 1; fi ;;
  *) echo "render.sh: unknown option $1" >&2; exit 2 ;;
esac
rm -rf "$tmp"

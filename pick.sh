#!/bin/sh
# Filter tools.csv by the four questions: collection, engines, refresh, what happens after the report.
# POSIX sh and awk only. No network.
set -e
here=$(dirname "$0")
col=""; ref=""; act=""; minE=""; maxP=""; beyond=""; sortby="price"
usage() {
  cat <<U
Usage: pick.sh [options]
  --collection interface|api|mixed|unpublished
  --refresh daily|weekly|on demand|unpublished
  --action report|briefs|content|execution|crawler|data
  --beyond-reporting        briefs, content or execution only
  --min-engines N           engines included on the entry plan
  --max-price N             published number, no currency conversion
  --sort price|engines|name (default price)
  -h, --help
U
}
while [ $# -gt 0 ]; do
  case "$1" in
    --collection) col="$2"; shift 2 ;;
    --refresh) ref="$2"; shift 2 ;;
    --action) act="$2"; shift 2 ;;
    --beyond-reporting) beyond=1; shift ;;
    --min-engines) minE="$2"; shift 2 ;;
    --max-price) maxP="$2"; shift 2 ;;
    --sort) sortby="$2"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "pick.sh: unknown option $1" >&2; usage >&2; exit 2 ;;
  esac
done
case "$sortby" in price|engines|name) ;; *) echo "pick.sh: bad --sort $sortby" >&2; exit 2 ;; esac
out=$(awk -F, -v col="$col" -v ref="$ref" -v act="$act" -v minE="$minE" -v maxP="$maxP" -v beyond="$beyond" -v sortby="$sortby" '
NR == 1 { next }
{
  if (col != "" && $8 != col) next
  if (ref != "" && $9 != ref) next
  if (act != "" && $12 != act) next
  if (beyond != "" && $12 != "briefs" && $12 != "content" && $12 != "execution") next
  if (minE != "" && ($6 == "" || $6 + 0 < minE + 0)) next
  if (maxP != "" && ($4 == "" || $4 + 0 > maxP + 0)) next
  price = ($4 == "") ? "no public price" : ($5 == "€" ? "EUR " $4 : $5 $4)
  key = ($4 == "") ? 999999 : $4
  if (sortby == "engines") key = 1000 - $6
  if (sortby == "name") key = NR
  printf "%s|%-30s %-16s %-7s %-12s %s\n", key, $2, price, ($6 == "" ? "n/a" : $6), $9, $12
}' "$here/tools.csv" | sort -t'|' -k1,1n | cut -d'|' -f2-)
printf '%-30s %-16s %-7s %-12s %s\n' tool entry_price engines refresh after_report
if [ -z "$out" ]; then echo "0 match"; exit 0; fi
printf '%s\n' "$out"
printf '%s match\n' "$(printf '%s\n' "$out" | wc -l | tr -d ' ')"

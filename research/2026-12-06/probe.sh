#!/bin/bash
# Reproduces probe.tsv: for each public repo, fetch the repo-root CNAME file
# and the GitHub Pages config. 404s are recorded, not skipped.
#
# Run from this directory with an authenticated `gh` (>=2.40).
# public_repos.txt is the 90 public names as of 2026-12-06; regenerate with:
#   gh repo list jpeckenpaugh --visibility public --limit 300 --json name --jq '.[].name' > public_repos.txt
cd "$(dirname "$0")" || exit 1
: > probe.tsv
while read -r n; do
  [ -z "$n" ] && continue
  cname=$(gh api "repos/jpeckenpaugh/$n/contents/CNAME" -H "Accept: application/vnd.github.raw" 2>cn.err)
  cst=$?
  if [ $cst -ne 0 ]; then
    cerr=$(head -1 cn.err)
    cname=""
    cflag="ERR:$cerr"
  else
    cflag="OK"
  fi
  cname=$(printf '%s' "$cname" | tr -d '\n' | sed 's/[[:space:]]*$//')
  pages=$(gh api "repos/jpeckenpaugh/$n/pages" 2>pg.err)
  pst=$?
  if [ $pst -ne 0 ]; then
    purl=""
    pcname=""
    pflag="ERR:$(head -1 pg.err)"
  else
    purl=$(printf '%s' "$pages" | python3 -c 'import sys,json;d=json.load(sys.stdin);print(d.get("html_url") or "")')
    pcname=$(printf '%s' "$pages" | python3 -c 'import sys,json;d=json.load(sys.stdin);print(d.get("cname") or "")')
    pflag="OK"
  fi
  printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$n" "$cflag" "$cname" "$pflag" "$purl" "$pcname" >> probe.tsv
done < public_repos.txt

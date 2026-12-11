#!/usr/bin/env bash
# Apply the portfolio fixes to your GitHub repos in one go.
#   bash 06_fixes/apply_fixes.sh              # commit and push
#   DRY_RUN=1 bash 06_fixes/apply_fixes.sh    # commit locally, do NOT push (check first)
# Requires git and push access (sign in with GitHub CLI `gh auth login` or a token).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="${WORK:-$HERE/_work}"; OWNER=Chala-prog
mkdir -p "$WORK"

clone() { rm -rf "$WORK/$1"; git clone -q "https://github.com/$OWNER/$1.git" "$WORK/$1"; }
finish() {   # $1 repo, $2 commit message
  cd "$WORK/$1"; git add -A
  if git diff --cached --quiet; then echo "[$1] already up to date"
  else
    git commit -q -m "$2"; echo "[$1] changes:"; git show --stat --oneline --format= HEAD | tail -n 25
    if [ "${DRY_RUN:-0}" = 1 ]; then echo "[$1] DRY RUN: not pushed"; else git push -q && echo "[$1] pushed"; fi
  fi
  cd "$HERE"
}

echo "== 1/4 capstone: .gitignore + remove stale files from earlier versions"
R=plp-capstone-retail-and-E-commerce-performance-chala-wakshuma; clone $R
cp "$HERE/$R/.gitignore" "$WORK/$R/.gitignore"
( cd "$WORK/$R"
  git rm -r -q --ignore-unmatch 'sql/q[0-9]*_*.sql' 'src/step[1-5]_*.py' docs/06_executive_summary.md docs/06_executive_summary.docx docs/06_executive_summary.pdf \
     presentation dashboard/dashboard_preview.png notebooks/retail_analysis_walkthrough.ipynb outputs/excel SYNC_TO_GITHUB.txt )
finish $R "Add .gitignore and remove stale files from earlier versions"

echo "== 2/4 A4: .gitignore, remove duplicate file, add live dashboard link"
R=plp-da-a4-student-eda-and-board-report; clone $R
cp "$HERE/$R/.gitignore" "$WORK/$R/.gitignore"
( cd "$WORK/$R"; git rm -q --ignore-unmatch "check_repo (1).py"
  python3 - <<'PY'
import re
p="README.md"; s=open(p,encoding="utf-8").read()
if "Live dashboard" not in s:
    line="**Live dashboard:** https://lookerstudio.google.com/reporting/0ba309f5-233e-4486-8cc6-c673a66defdd\n"
    parts=s.split("\n\n",2)          # title, first paragraph, rest
    s=parts[0]+"\n\n"+parts[1]+"\n\n"+line+("\n"+parts[2] if len(parts)>2 else "")
    open(p,"w",encoding="utf-8").write(s)
PY
)
finish $R "Add .gitignore, remove duplicate file, add live dashboard link to README"

echo "== 3/4 QuickNotes: replace README"
R=quicknotes-system-design; clone $R
cp "$HERE/$R/README.md" "$WORK/$R/README.md"
if [ -f "$WORK/$R/docs/screenshot.png" ]; then
  sed -i 's#<!--SCREENSHOT-->#![QuickNotes screenshot](docs/screenshot.png)#' "$WORK/$R/README.md"
else
  sed -i '/<!--SCREENSHOT-->/d' "$WORK/$R/README.md"
  echo "[$R] NOTE: no docs/screenshot.png yet. Add one, then re-run this script to show it in the README."
fi
finish $R "Rewrite README: results first, how to run, key design decisions"

echo "== 4/4 profile repo: Chala-prog/Chala-prog"
R=Chala-prog
if clone $R 2>/dev/null; then
  cp "$HERE/$R/README.md" "$WORK/$R/README.md"; finish $R "Add profile README"
else
  echo "[$R] repo not found: create it first at https://github.com/new (name: Chala-prog, Public, tick 'Add a README'), then re-run."
fi
echo "Done."

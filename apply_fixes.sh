#!/usr/bin/env bash
# Apply the remaining portfolio fixes to your GitHub repos in one go.
#   DRY_RUN=1 bash 06_fixes/apply_fixes.sh    # commit locally, do NOT push (check first)
#   bash 06_fixes/apply_fixes.sh              # commit and push
# Needs git + push access (`gh auth login` or a personal access token). Windows: use Git Bash.
# It never overwrites your own README text: it only inserts, and only deletes duplicates/stale files.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="${WORK:-$HERE/_work}"; OWNER=Chala-prog
mkdir -p "$WORK"

clone() { rm -rf "$WORK/$1"; git clone -q "https://github.com/$OWNER/$1.git" "$WORK/$1"; }
finish() {   # $1 repo, $2 commit message
  cd "$WORK/$1"; git add -A
  if git diff --cached --quiet; then echo "[$1] already up to date"
  else
    git commit -q -m "$2"; echo "[$1] changes:"; git show --stat --oneline --format= HEAD | tail -n 30
    if [ "${DRY_RUN:-0}" = 1 ]; then echo "[$1] DRY RUN: not pushed"; else git push -q && echo "[$1] pushed"; fi
  fi
  cd "$HERE"
}

echo "== 1/5 capstone: remove stale files from earlier versions (.gitignore already present)"
R=plp-capstone-retail-and-E-commerce-performance-chala-wakshuma; clone $R
( cd "$WORK/$R"
  git rm -r -q --ignore-unmatch 'sql/q[0-9]*_*.sql' 'src/step[1-5]_*.py' docs/06_executive_summary.md docs/06_executive_summary.docx docs/06_executive_summary.pdf \
     presentation dashboard/dashboard_preview.png notebooks/retail_analysis_walkthrough.ipynb outputs/excel SYNC_TO_GITHUB.txt )
finish $R "Remove stale files from earlier versions"

echo "== 2/5 A4: remove duplicate file, add live dashboard link (.gitignore already present)"
R=plp-da-a4-student-eda-and-board-report; clone $R
( cd "$WORK/$R"; git rm -q --ignore-unmatch "check_repo (1).py"
  python3 - <<'PY'
p="README.md"; s=open(p,encoding="utf-8").read()
if "Live dashboard" not in s:
    line="**Live dashboard:** https://lookerstudio.google.com/reporting/0ba309f5-233e-4486-8cc6-c673a66defdd\n"
    parts=s.split("\n\n",2)
    s=parts[0]+"\n\n"+parts[1]+"\n\n"+line+("\n"+parts[2] if len(parts)>2 else "")
    open(p,"w",encoding="utf-8").write(s)
PY
)
finish $R "Remove duplicate file; add live dashboard link to README"

echo "== 3/5 QuickNotes: remove root duplicates of docs/, add 'Design at a glance' block"
R=quicknotes-system-design; clone $R
( cd "$WORK/$R"
  for f in api-design.md architecture.md data-model.md; do
    if [ -f "$f" ] && [ -f "docs/$f" ] && cmp -s "$f" "docs/$f"; then git rm -q "$f"; echo "[$R] removed duplicate $f"; fi
  done
  if ! grep -q "Design at a glance" README.md; then
    python3 - "$HERE/quicknotes-system-design/README_insert.md" <<'PY'
import sys,re
ins=open(sys.argv[1],encoding="utf-8").read()
s=open("README.md",encoding="utf-8").read()
m=re.search(r"^## ",s,flags=re.M)          # insert before the first section heading
s=s[:m.start()]+ins+s[m.start():] if m else s+"\n"+ins
open("README.md","w",encoding="utf-8").write(s)
PY
  fi
  if [ -f docs/screenshot.png ] && ! grep -q "docs/screenshot.png" README.md; then
    python3 - <<'PY'
s=open("README.md",encoding="utf-8").read().split("\n")
i=next(k for k,l in enumerate(s) if l.startswith("# "))
s.insert(i+1,"\n![QuickNotes screenshot](docs/screenshot.png)")
open("README.md","w",encoding="utf-8").write("\n".join(s))
PY
  fi )
finish $R "Remove duplicate design docs from root; add design-at-a-glance summary"

echo "== 4/5 profile repo: $OWNER/$OWNER (exists: left unchanged)"
R=$OWNER
if clone $R 2>/dev/null; then
  if [ -f "$WORK/$R/README.md" ]; then echo "[$R] profile README already live: not touching it"
  else cp "$HERE/Chala-prog/README.md" "$WORK/$R/README.md"; finish $R "Add profile README"; fi
else
  echo "[$R] NOT FOUND: create it first at https://github.com/new (name exactly: $OWNER, Public, tick 'Add a README'), then re-run."
fi

echo "== 5/5 career pack: remove duplicate copies at the repo root and the superseded QuickNotes drafts"
R=plp-da-career-pack; clone $R
( cd "$WORK/$R"
  git rm -q --ignore-unmatch apply_fixes.sh hiring_manager_lens.md linkedin_evidence.md live_notes_sheet.md number_to_code_map.md README_insert.md cv_data_analytics_projects.docx pinned_repos_review.md portfolio_checklist.md 06_fixes_README.md interview_README.md 01_portfolio/quicknotes_README_improved.md 06_fixes/quicknotes-system-design/README.md )
finish $R "Remove duplicate root files and superseded draft"
echo "Done."

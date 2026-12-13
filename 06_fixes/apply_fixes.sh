#!/usr/bin/env bash
# Apply the remaining portfolio fixes to your GitHub repos. No Python needed (works in Git Bash on Windows).
#   DRY_RUN=1 bash 06_fixes/apply_fixes.sh    # commit locally, do NOT push (check first)
#   bash 06_fixes/apply_fixes.sh              # commit and push
# Needs git + push access (`gh auth login` or a personal access token).
# Each step runs on its own: if one fails, the others still run and a summary is printed at the end.
# It never overwrites your own README text: it only inserts a block / link, and deletes duplicate or stale files.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="${WORK:-$HERE/_work}"; OWNER=Chala-prog
NEW_LINK="qc5gYRzlBsY"                                   # current dashboard share-link id: https://datastudio.google.com/s/qc5gYRzlBsY
OLD_LINKS="kVu4JE7gFjY u7AkbOHH6nc"                       # earlier share-link ids to replace
A4_LINE='**Live dashboard:** https://lookerstudio.google.com/reporting/0ba309f5-233e-4486-8cc6-c673a66defdd'
FAILED=""
mkdir -p "$WORK"
echo "apply_fixes.sh v5 (no Python needed)  DRY_RUN=${DRY_RUN:-0}"

clone() { rm -rf "$WORK/$1"; git clone -q "https://github.com/$OWNER/$1.git" "$WORK/$1"; }
relink() {   # replace old dashboard share-link ids in the text files of the current folder
  for id in $OLD_LINKS; do
    for f in $(grep -rlI --exclude-dir=.git "$id" . 2>/dev/null); do sed "s#$id#$NEW_LINK#g" "$f" > "$f.tmp" && mv "$f.tmp" "$f"; done
  done
}
finish() {   # $1 repo, $2 commit message
  cd "$WORK/$1" || return 1; git add -A
  if git diff --cached --quiet; then echo "[$1] already up to date"
  else
    git commit -q -m "$2" || return 1
    echo "[$1] changes:"; git show --stat --oneline --format= HEAD | tail -n 30
    if [ "${DRY_RUN:-0}" = 1 ]; then echo "[$1] DRY RUN: not pushed"; else git push -q && echo "[$1] pushed" || return 1; fi
  fi
}
run_step() { local name="$1"; shift; if ( set -e; "$@" ); then echo "-> $name: OK"; else echo "-> $name: FAILED"; FAILED="$FAILED\n  - $name"; fi; echo; }

step_capstone() {
  R=plp-capstone-retail-and-E-commerce-performance-chala-wakshuma; clone $R; cd "$WORK/$R"
  git rm -r -q --ignore-unmatch 'sql/q[0-9]*_*.sql' 'src/step[1-5]_*.py' docs/06_executive_summary.md docs/06_executive_summary.docx docs/06_executive_summary.pdf \
     presentation dashboard/dashboard_preview.png notebooks/retail_analysis_walkthrough.ipynb outputs/excel SYNC_TO_GITHUB.txt
  relink
  finish $R "Update dashboard link in text files"
  echo "[$R] NOTE: PDFs/PPTX/XLSX embed the link too. Upload them from capstone_dashboard_link_update.zip (see 06_fixes/README.md)."
}
step_a4() {
  R=plp-da-a4-student-eda-and-board-report; clone $R; cd "$WORK/$R"
  git rm -q --ignore-unmatch "check_repo (1).py"
  if ! grep -q "Live dashboard" README.md; then
    awk -v line="$A4_LINE" '{sub(/\r$/,"")} $0=="" && !done {n++; if(n==2){print ""; print line; done=1}} {print}' README.md > README.tmp && mv README.tmp README.md
  fi
  finish $R "Remove duplicate file; add live dashboard link to README"
}
step_quicknotes() {
  R=quicknotes-system-design; clone $R; cd "$WORK/$R"
  for f in api-design.md architecture.md data-model.md; do
    if [ -f "$f" ] && [ -f "docs/$f" ] && cmp -s "$f" "docs/$f"; then git rm -q "$f"; echo "[$R] removed duplicate $f"; fi
  done
  if ! grep -q "Design at a glance" README.md; then
    awk -v insfile="$HERE/quicknotes-system-design/README_insert.md" '/^## / && !done {while((getline l < insfile)>0) print l; close(insfile); done=1} {print}' README.md > README.tmp && mv README.tmp README.md
  fi
  if [ -f docs/screenshot.png ] && ! grep -q "docs/screenshot.png" README.md; then
    awk '/^# / && !done {print; print ""; print "![QuickNotes screenshot](docs/screenshot.png)"; done=1; next} {print}' README.md > README.tmp && mv README.tmp README.md
  fi
  finish $R "Remove duplicate design docs from root; add design-at-a-glance summary"
}
step_profile() {
  R=$OWNER; clone $R; cd "$WORK/$R"
  [ -f README.md ] || cp "$HERE/Chala-prog/README.md" README.md
  relink
  finish $R "Update dashboard link in profile README"
}
step_careerpack() {
  R=plp-da-career-pack; clone $R; cd "$WORK/$R"
  git rm -q --ignore-unmatch apply_fixes.sh hiring_manager_lens.md linkedin_evidence.md live_notes_sheet.md number_to_code_map.md README_insert.md \
     cv_data_analytics_projects.docx pinned_repos_review.md portfolio_checklist.md MANUAL_CLEANUP_NO_TERMINAL.md 06_fixes_README.md interview_README.md \
     01_portfolio/quicknotes_README_improved.md 06_fixes/quicknotes-system-design/README.md
  relink
  finish $R "Remove duplicate root files and superseded drafts; update dashboard link"
}

echo "== 1/5 capstone";      run_step capstone step_capstone
echo "== 2/5 A4";            run_step A4 step_a4
echo "== 3/5 QuickNotes";    run_step QuickNotes step_quicknotes
echo "== 4/5 profile repo";  run_step profile step_profile
echo "== 5/5 career pack";   run_step career-pack step_careerpack
if [ -n "$FAILED" ]; then printf "SOME STEPS FAILED:$FAILED\n"; echo "Copy the messages above to get help; the other steps were applied."; exit 1; else echo "All steps finished."; fi

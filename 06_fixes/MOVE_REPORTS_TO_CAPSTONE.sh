#!/usr/bin/env bash
# Moves the 7 capstone report files (new dashboard link) that were uploaded to THIS repo by mistake
# into the capstone repo, then removes the reports/ folder from this repo.
# Run from the root of your local plp-da-career-pack clone, after `git pull`:
#   DRY_RUN=1 bash 06_fixes/MOVE_REPORTS_TO_CAPSTONE.sh     # preview only: changes nothing here, pushes nothing
#   bash 06_fixes/MOVE_REPORTS_TO_CAPSTONE.sh               # commit and push
# Safety: reports/ is only deleted here AFTER the files are safely in the capstone repo.
set -u
OWNER=Chala-prog; CAP=plp-capstone-retail-and-E-commerce-performance-chala-wakshuma
CAP_URL="${CAP_URL:-https://github.com/$OWNER/$CAP.git}"
ROOT="$(git rev-parse --show-toplevel)"; WORK="$ROOT/_capstone_tmp"
FILES="executive_summary.pdf executive_summary.docx slides.pdf slides.pptx visual_report.pdf stakeholder_summary.xlsx dashboard.png"
DRY="${DRY_RUN:-0}"
if [ ! -d "$ROOT/reports" ]; then echo "No reports/ folder here: nothing to move (already done)."; exit 0; fi

echo "== 1/2 copy the files into the capstone repo"
rm -rf "$WORK"; git clone -q "$CAP_URL" "$WORK" || { echo "clone failed: check your internet connection and sign-in"; exit 1; }
mkdir -p "$WORK/reports"
MISSING=0
for f in $FILES; do
  if [ -f "$ROOT/reports/$f" ]; then cp "$ROOT/reports/$f" "$WORK/reports/$f"; else echo "missing here: reports/$f"; MISSING=1; fi
done
if [ "$MISSING" = 1 ]; then echo "Some files are missing: run 'git pull' first, then try again. Nothing was changed."; rm -rf "$WORK"; exit 1; fi
S1=0
( cd "$WORK" && git add -A
  if git diff --cached --quiet; then echo "capstone already up to date"
  else
    git commit -q -m "Update dashboard link in reports (PDF, slides, Excel)" && git show --stat --oneline --format= HEAD || exit 1
    if [ "$DRY" = 1 ]; then echo "DRY RUN: not pushed"; else git push -q && echo "pushed to capstone"; fi
  fi ) && S1=1
rm -rf "$WORK"
if [ "$S1" != 1 ]; then echo "Step 1 FAILED: NOT deleting reports/ here, so nothing is lost. Copy the messages above and ask for help."; exit 1; fi

echo "== 2/2 remove reports/ from the career pack"
cd "$ROOT" || exit 1
if [ "$DRY" = 1 ]; then echo "DRY RUN: would remove these files from this repo (nothing changed):"; git ls-files reports | sed 's/^/   /'; echo "Done (dry run)."; exit 0; fi
git rm -r -q reports && git commit -q -m "Remove capstone reports uploaded here by mistake" && git push -q && echo "pushed" && echo "Done."

# How to run `apply_fixes.sh` (complete step-by-step)

**What it does:** cleans up your GitHub repos in one go (deletes duplicate/stale files, adds the dashboard link, adds the QuickNotes design table, updates the dashboard link). **Run time:** about 2 minutes. **It is safe:** the first run (`DRY_RUN=1`) pushes nothing, and you can re-run it any time ("already up to date" means nothing left to change).

---
## Part 1: One-time setup (10 minutes)

### Step 1. Install Git
- **Windows:** download **Git for Windows** from https://git-scm.com/download/win and install it with the default options. This also installs **Git Bash**, the program you will use.
- **Mac:** open **Terminal** and type `git --version`; accept the prompt to install the developer tools if asked.
- **Linux:** `sudo apt install git`.

### Step 2. Download and unzip the pack
1. Download `plp-da-career-pack-v5.zip`.
2. Right-click > **Extract All** (Windows) or double-click (Mac). Put the folder somewhere simple, e.g. `C:\Users\<you>\plp-da-career-pack-v5`.
3. Inside it you should see `README.md`, `01_portfolio`, ... and `06_fixes` (which contains `apply_fixes.sh`).

### Step 3. Open Git Bash **in that folder**
- **Windows 10:** open the folder in File Explorer, right-click an empty area > **Git Bash Here**. **Windows 11:** right-click > **Show more options** > **Git Bash Here**.
- **Mac/Linux:** open Terminal and type `cd ` (with a space), drag the folder into the window, press Enter.

Check you are in the right place. Type:
```bash
ls
```
You must see `06_fixes` in the list. If not, you are in the wrong folder (go back to Step 3).

### Step 4. Tell Git who you are (needed for commits; only once)
Use your name and the email linked to your GitHub account (or your GitHub "noreply" email from https://github.com/settings/emails):
```bash
git config --global user.name "Chala Wakshuma"
git config --global user.email "your-email@example.com"
```
Check Git works: `git --version` should print a version number.

### Step 5. Sign in to GitHub (so the script can push)
You only need this for the **real** run (Part 3); the dry run works without it.
- **Windows (easiest):** Git for Windows includes **Git Credential Manager**. On the first push a browser window opens: click **Sign in with your browser**, log in to GitHub and click **Authorize**. Nothing else to do.
- **Or use GitHub CLI (any system):** install from https://cli.github.com, then run `gh auth login` and choose: GitHub.com > HTTPS > **Yes** (authenticate Git) > Login with a web browser. Follow the code shown.
- **Or a token:** GitHub > Settings > Developer settings > Personal access tokens > generate one with **repo** scope; when Git asks for a password, paste the token (not your GitHub password).

---
## Part 2: Dry run (nothing is pushed)
```bash
DRY_RUN=1 bash 06_fixes/apply_fixes.sh
```
Wait about a minute. For each repo you should see a block like this:
```
== 2/5 A4
[plp-da-a4-student-eda-and-board-report] changes:
 check_repo (1).py | 24 ---
 README.md         |  2 ++
[plp-da-a4-student-eda-and-board-report] DRY RUN: not pushed
-> A4: OK
```
What a good result looks like:
| Step | Expected |
|---|---|
| 1/5 capstone | ~5 text files changed (dashboard link); a NOTE reminding you to upload `capstone_dashboard_link_update.zip` |
| 2/5 A4 | `check_repo (1).py` deleted; `README.md` +2 lines (live dashboard link) |
| 3/5 QuickNotes | `api-design.md`, `architecture.md`, `data-model.md` removed from the root; `README.md` +11 lines (Design at a glance) |
| 4/5 profile repo | link updated in `README.md` (or "already up to date") |
| 5/5 career pack | 11 duplicate or obsolete files deleted; the dashboard link updated in about 6 files |
| Last line | `All steps finished.` |

If any step says **FAILED**, do not continue: copy the messages above it and send them to me (see Troubleshooting).

---
## Part 3: The real run (pushes to GitHub)
When the dry run looks right:
```bash
bash 06_fixes/apply_fixes.sh
```
Each step now ends with `[repo] pushed` (or "already up to date"). The first push may open the browser sign-in from Step 5.

### Clean up the temporary folder (important)
The script downloads working copies into `06_fixes/_work`. Delete it so it never gets committed:
```bash
rm -rf 06_fixes/_work
```

---
## Part 4: Check the result (private/incognito window)
- [ ] https://github.com/Chala-prog/plp-da-a4-student-eda-and-board-report : no `check_repo (1).py`; "Live dashboard" link under the title.
- [ ] https://github.com/Chala-prog/quicknotes-system-design : root contains only `README.md`, `api.js`, `index.html`, `style.css`, `docs/`; README shows "Design at a glance".
- [ ] https://github.com/Chala-prog/plp-da-career-pack : root contains only `README.md` and the numbered folders.
- [ ] https://github.com/Chala-prog/Chala-prog : profile README shows; dashboard link opens.
- [ ] Capstone README link opens `https://datastudio.google.com/s/qc5gYRzlBsY`.

## Part 5: Two things the script cannot do
1. **Capstone PDFs, slides and Excel** contain the dashboard link inside the files. Unzip `capstone_dashboard_link_update.zip`, then in the capstone repo on GitHub: **Add file > Upload files**, drag the unzipped `reports/` files (and others, same folder names), **Commit changes**.
2. **Upload the v5 pack files** (new README, guides, evidence folder) to `plp-da-career-pack`: **Add file > Upload files**, drag the contents of the unzipped folder (keep the folder structure), commit. Run the script **after** this so step 5 removes the old duplicates.

---
## Troubleshooting
| Message | Cause and fix |
|---|---|
| `bash: 06_fixes/apply_fixes.sh: No such file or directory` | Wrong folder. Run `ls`; you must see `06_fixes`. Use Step 3 again. |
| `git: command not found` | Git is not installed, or you used PowerShell/CMD. Install Git (Step 1) and use **Git Bash**. |
| `$'\r': command not found` | The script was saved with Windows line endings (e.g. edited in Notepad). Fix: `sed -i 's/\r$//' 06_fixes/apply_fixes.sh`, then run again. |
| `Author identity unknown` / `Please tell me who you are` | Do Step 4. |
| `Authentication failed`, `could not read Username`, `403` or `Permission denied` | Sign in again (Step 5). With a token, it needs **repo** scope. |
| `rejected ... non-fast-forward` or `fetch first` | The repo changed on GitHub since the clone. Just run the script again (it clones fresh each time). |
| `... FAILED` for one step only | The other steps still ran. Copy the messages above that line and send them to me. |
| `Repository not found` | Check the repo name and that you are signed in to the right GitHub account. |
| The dry run shows changes you did not expect | Stop and send me the output. Nothing has been pushed. |

**No terminal at all?** Follow `06_fixes/MANUAL_CLEANUP_NO_TERMINAL.md` (browser only, or GitHub Codespaces).

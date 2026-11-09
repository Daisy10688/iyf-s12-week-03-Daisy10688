# Week 3 Terminal Practice Log

These commands were actually run in Git Bash during this practice session. The practice folders are under `work/terminal-practice`; the Week 1 and Week 2 repos were only read, not edited.

## Task 5.1 — Navigation and structure

| Command | Result |
| --- | --- |
| `pwd` | Showed `/c/Users/admin/Documents/Codex/2026-11-09/f`. |
| `ls` | Listed `outputs` and `work`. |
| `cd ~/Documents` | Moved to `/c/Users/admin/Documents`. |
| `pwd` | Confirmed the Documents path. |
| `ls` | Listed `Codex`, `My Music`, `My Pictures`, and `My Videos`. |
| `cd ..` | Parent navigation was denied by the environment. |
| `cd ~` | Home navigation was denied by the environment. |
| `cd /c/Users/admin/Documents/Codex/2026-11-09/f/work` | Returned to the allowed workspace. |
| `mkdir -p terminal-practice` | Created the scratch practice folder. |
| `cd terminal-practice` | Entered the scratch folder. |
| `mkdir -p my-project/src/css my-project/src/js my-project/src/images my-project/docs my-project/tests` | Created the requested structure. |
| `touch my-project/README.md` | Created the README. |
| `ls -R my-project` | Confirmed all folders and the README. |

## Task 5.2 — File operations

| Command | Result |
| --- | --- |
| `mkdir -p file-ops/docs` | Created the docs folder. |
| `touch file-ops/index.html` | Created an empty HTML file. |
| `cat file-ops/index.html` | Viewed the empty file. |
| `cp file-ops/index.html file-ops/backup.html` | Copied the file. |
| `mv file-ops/backup.html file-ops/docs/` | Moved the copy into docs. |
| `mv file-ops/index.html file-ops/home.html` | Renamed the original. |
| `rm file-ops/home.html` | Removed the disposable practice file. |
| `mkdir -p file-ops/src/css` | Created a nested CSS folder. |
| `touch file-ops/src/css/styles.css` | Created a test stylesheet. |
| `cp -r file-ops/src file-ops/src-backup` | Copied the directory. |
| `mv file-ops/src-backup file-ops/archive` | Moved the copied directory. |
| `mkdir file-ops/empty` and `rmdir file-ops/empty` | Created and removed an empty directory. |
| `rm -r file-ops/archive` | Removed the copied practice directory. |
| `ls -R file-ops` | Confirmed remaining files and folders. |

## Task 5.3 — Search and file inspection

Commands run against the Week 2 portfolio folder in read-only mode:

- `find . -maxdepth 1 -type f -name '*.html' | sort` listed 8 HTML pages.
- `find . -maxdepth 1 -type f -name '*.html' | wc -l` returned 8.
- `grep -il 'contact' ./*.html` listed `about.html`, `contact.html`, `flexbox-practice.html`, `index.html`, and `project.html`.
- `find . -maxdepth 1 -type f -mtime -7 -print` listed the 8 HTML pages and `styles.css`.
- `grep -n 'class' index.html` searched the home page for class attributes.
- `grep -r -n 'button' --include='*.html' . | head -10` showed the first 10 matches.
- `head -10 styles.css` and `tail -10 styles.css` displayed the start and end of the stylesheet.
- `wc index.html` returned 6 lines, 151 words, and 2,913 bytes.
- `wc -l styles.css` returned 17 lines.
- `grep -oh '\bdiv\b' ./*.html | wc -l` returned 72 matches.
- `find . -type f -name '*.css' -not -path './iyf-s12-week-01-*/*' -not -path './iyf-s12-week-02-*/*'` listed `styles.css`.

The `history | tail -10` query also ran. Its output included the final conflict-resolution commands, `git log --oneline --graph --all`, and the history query itself.

## Task 5.4 and daily scripting practice

- Created `new-project.sh`; verified the no-argument usage response, then ran `./new-project.sh demo-app`. It created `README.md`, `src/index.html`, `src/css/styles.css`, and `src/js/main.js` under `demo-app/`.
- Created and ran `boilerplate.sh boilerplate-demo.html`; `head -10 boilerplate-demo.html` confirmed the doctype, viewport meta, stylesheet link, and deferred script.
- Created and verified `daily-challenge-1/` with `src/index.html`, `src/css/style.css`, `src/js/app.js`, and `README.md`.

## Task 6 practice repository

A throwaway local repository at `git-practice/` was initialized, committed, branched, merged, and used to resolve a real README conflict. Its practice commits are local only and are not the Week 3 submission history.

## Task 5.2 — Portfolio organization challenge

In Git Bash, from `C:/Users/admin/OneDrive/Desktop/week 3/iyf-s12-week-03-Daisy10688`, ran:

```bash
mkdir -p css
mv styles.css css/styles.css
sed -i 's|href="styles.css"|href="css/styles.css"|g' ./*.html
```

This moved the Week 2 stylesheet into `css/` and updated stylesheet links in the eight portfolio pages. The Week 1 and Week 2 source repositories were not changed.

## Task 5.3 — Week 3 portfolio command results

After copying the portfolio and practice files into this repository, the Git Bash queries returned 2 CSS files, 18 files modified in the last 7 days, a `flex` match in `css/styles.css`, 72 `div` tag-name matches across the eight portfolio HTML files, 17 lines in `css/styles.css`, and 8 portfolio HTML pages. `grep -il 'contact' ./*.html` listed `about.html`, `contact.html`, `flexbox-practice.html`, `index.html`, and `project.html`.

The captured last ten Git Bash history entries at the end of the scratch Git exercise were:

```text
git commit -m 'Docs: add terminal practice log'
cat > .gitignore <<'EOF'  (the following lines were the here-document contents)
git add .gitignore
git commit -m 'Add: ignore editor and temp files'
printf '\\nPractice history reviewed.\\n' >> README.md
git add README.md
git commit -m 'Update: summarize Git workflow practice'
git log --oneline -5
history | tail -10
history | tail -12
```

Those entries came from the separate local scratch repository, not this submission repository.

## Task 5.4 and daily challenge scripts

`new-project.sh` and `boilerplate.sh` were created and run in the scratch practice folder before they were copied here. `new-project.sh` printed its usage when no name was given and created a `demo-app` scaffold when run with that name. `boilerplate.sh` generated `boilerplate-demo.html`; its structure was inspected with `head -10`.

`daily-challenge-1/` was created from the terminal and contains the requested `src/index.html`, `src/css/style.css`, `src/js/app.js`, and `README.md`. `daily-challenge-2.md` records the actual search results from this repo.

## Task 6 scratch Git practice

A throwaway local repository at `git-practice/` was initialized, committed, branched, merged, and used to resolve a real README conflict. Its practice commits are local only and are not the Week 3 submission history. When this log was first written, the Week 3 repo did not yet have the portfolio commit; it now has an initial README commit and a separate portfolio commit. Submission branch, merge-conflict, and pair-lab evidence are still pending.

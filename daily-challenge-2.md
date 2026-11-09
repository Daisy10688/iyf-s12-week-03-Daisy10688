# Day 2: Find Command Mastery

Commands were run from the Week 3 portfolio repository in Git Bash.

1. **CSS files found:** `css/styles.css` and `daily-challenge-1/src/css/style.css` (2 total).
2. **Files modified in the last 7 days:** 18. The Week 2 portfolio copy and Week 3 practice files were added during this session.
3. **CSS files containing `flex`:** `css/styles.css`.
4. **Occurrences of the word `div` in the portfolio HTML files:** 72, counting both opening and closing tag names.

Commands used:

```bash
find . -type f -name "*.css" -not -path "./.git/*"
find . -type f -mtime -7 -not -path "./.git/*"
find . -type f -name "*.css" -not -path "./.git/*" -print0 | xargs -0 grep -il "flex"
grep -oh "\\bdiv\\b" ./*.html | wc -l
```

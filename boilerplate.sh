#!/bin/bash
set -e
FILE_NAME="${1:-index.html}"
if [[ "$FILE_NAME" != *.html ]]; then
  echo "Usage: ./boilerplate.sh [file.html]" >&2
  exit 1
fi
cat > "$FILE_NAME" <<'HTML'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>New page</title>
  <link rel="stylesheet" href="css/styles.css">
  <script src="js/main.js" defer></script>
</head>
<body>
  <main>
    <h1>New page</h1>
  </main>
</body>
</html>
HTML
echo "Created $FILE_NAME"


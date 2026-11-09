#!/bin/bash
set -e
PROJECT_NAME="${1:-}"
if [ -z "$PROJECT_NAME" ]; then
    echo "Usage: ./new-project.sh project-name" >&2
    exit 1
fi
mkdir -p "$PROJECT_NAME"/{src/{css,js,images},docs,tests}
touch "$PROJECT_NAME"/README.md "$PROJECT_NAME"/src/index.html "$PROJECT_NAME"/src/css/styles.css "$PROJECT_NAME"/src/js/main.js
printf '# %s\n' "$PROJECT_NAME" > "$PROJECT_NAME"/README.md
echo "Project $PROJECT_NAME created successfully!"

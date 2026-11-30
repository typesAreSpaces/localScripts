#!/bin/bash
DESC="Summarize changes, commit, and push"
set -euo pipefail

OUTPUT="Review the changes in the current Git repository, including staged, unstaged, and untracked files. Read the relevant diffs and files to understand what changed and why. Follow the repository's instructions and commit message conventions.

Stage the changes relevant to the current task, leaving unrelated work, secrets, and generated artifacts out of the commit. 

Write a concise, accurate commit message with an imperative subject summarizing the changes. Add a short body explaining the purpose and notable behavior changes when useful. Commit the summary and push it."

printf '%s\n' "$OUTPUT" | pbcopy

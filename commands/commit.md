---
description: Stage all changes, summarize, and commit
---

# Commit

Stage all changes, generate a commit message from the diff, then commit.

## Steps

1. Run `git add .` to stage all edited files.
2. Run these in parallel:
   - `git status` (no `-uall`)
   - `git diff --cached --stat`
   - `git diff --cached --diff-filter=M`
   - `git log -5 --oneline` (for style reference)
3. If nothing is staged, stop and tell the user.
4. Write a commit message in this format:

   ```
   Summary of changes
   - change
   - change
   ```

   Guidelines:
   - Review the whole diff and explain the intent and effect of the changes.
   - Mention the files changed and what was changed.
   - Someone familiar with the codebase but not these changes should understand why.
   - First line is a short summary. Use bullets for multiple changes.
   - No `Co-Authored-By` trailer.

5. Commit with `git commit -m "$(cat <<'EOF' ... EOF)"`.
7. Report the commit results in one or two sentences.

## Safety

- Never skip hooks (no `--no-verify`).
- Do not push, as this may cause automatic deployment. You likely don't have access to github credentials.
- Warn before committing files that look like secrets (`.env`, credentials, keys).

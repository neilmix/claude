---
description: Review commit diff and recommend documentation/comment updates that were missed
---

# Commit Reflection

Review the diff of recent commits and identify code changes that should have accompanying documentation or comment updates but didn't get them.

## Guiding Principles

- **Terse** - Minimal words, maximum signal
- **Tactical** - Specific and actionable, not abstract guidance
- **Evidence-based** - Each recommendation must tie to a specific code change
- **Simplest thing possible** - Seek to improve, not fix
- **Project-local only** - Never modify global config or ~/.claude/

## Update Targets

| Target | Location | When to use |
|--------|----------|-------------|
| CLAUDE.md | `./CLAUDE.md` | Project conventions, gotchas, tool usage |
| Docs | `**.md` | Documentation gaps introduced by the changes |
| Code | code files | Comments that should be added or updated |

Guidelines:
- Only update CLAUDE.md with topics that affect the entire project. Avoid context bloat.
- Prefer code comments for isolated topics. Explain why. Don't repeat what the code already says.
- Use docs for procedures and architecture.
- Flag stale documentation or comments that the diff made inaccurate.

## Output Format

Present a single numbered list of desirable changes:

```
1. [CLAUDE.md] <brief description of what to add/update>
2. [doc:path/to/file.md] <brief description of doc to update>
3. [code:path/to/file.ext:line] <comment to add or update>
4. etc...
```

## Instructions

1. Inspect the diff of uncommitted files using `git status` (no `-uall`), `git diff --cached --stat`, and `git diff --cached --diff-filter=M`
2. For each meaningful code change, check whether related docs and comments are consistent and complete
3. Apply the guiding principles strictly - when in doubt, leave it out
4. Present the numbered list above
5. Proceed with the updates

If the diff has no missing documentation/comment updates, say so briefly and don't force recommendations.

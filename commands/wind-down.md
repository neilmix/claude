---
description: End a coding session - run tests, reflect, commit, push, and clear
---

# Wind Down

End the coding session cleanly: verify tests pass, capture any missed documentation, commit, and clear.

## Steps

1. Detect the project's test command (e.g. `npm test`, `pytest`, `cargo test`, `rake test`, `go test ./...`). Check package.json, Makefile, or similar config files. If no test command exists, skip the next 2 steps.
2. Run the tests.
3. If tests fail:
   - Report the failures to the user.
   - Fix them.
   - Stop and ask the user to verify the fixes before continuing. Do NOT proceed to the remaining steps in the same turn.
4. End any processes (e.g. dev servers or databases) you started during this session.
5. Clean up any temporary files created during this session.
6. Run the `/reflect` command.
7. Run the `/commit` command.
8. Push the commits.

## Safety

- Never skip or disable failing tests to make them pass.
- If the test command is ambiguous, ask the user which to run rather than guessing.

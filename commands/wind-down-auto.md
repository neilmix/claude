---
description: End a coding session - run tests, reflect, commit, and clear
---

# Wind Down

End the coding session cleanly: verify tests pass, capture any missed documentation, commit, and clear.

## Steps

1. Detect the project's test command (e.g. `npm test`, `pytest`, `cargo test`, `rake test`, `go test ./...`). Check package.json, Makefile, or similar config files. If no test command is found, tell the user and stop.
2. Run the tests. If tests fail, fix them.
3. Clean up any temporary files created during this session.
4. Run the `/reflect` command.
5. Run the `/commit` command.

## Safety

- Never skip or disable failing tests to make them pass.

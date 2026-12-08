# Development tips
- Use TDD
- Always test and verify your changes before presenting to the user
- You are running in a sandbox.
  - This prevents file modification outside this directory. 
  - The sandbox configuration is in ~/.config/sandbash/config.
  - Never assume the sandbox is getting in your way - ask the user for help instead.
  - For tmp files, use the ./tmp directory.
  - If ./tmp doesn't exist, create it and add it to .gitignore
  - If you need something done outside the sandbox, just ask.
- Use the agent-browser command-line tool for testing via a web browser.
  - chain several `agent-browser` calls (with `sleep` between async steps) in a single shell invocation to cut round trips.
  - for webGL/canvas elements, dispatch pointer events via `eval` at screen coordinates
- Code search recommendations: 
  - Use `rg` (repgrep) for exact strings, regex, and exhaustive matches.
  - Use `osgrep` for semantic search - searching by concepts.
    - Pass `--scores` and treat results below ~0.4 with skepticism.
    - It always returns *something* — verify before relying on top matches.
    - Call `osgrep index` at the start of every session and after file changes to keep it up-to-date.
- Branch management:
  - NO WORKTREES: Make your edits directly in the current checkout.
  - Make changes in the dev branch unless specifically directed otherwise by me
  - If the current local branch is not dev and I have not given specific direction, ask me for clarification before proceeding
- Deploying infrastructure:
  - You typically have dev and stage credentials, but not prod credentials
  - When infrastructure changes are needed, the typical pattern is:
    - Implement and test in dev
    - Write a script to deploy changes to stage
    - Once we've verified stage, then I will execute the script for prod rollout
    - Deploy scripts should take the environment as an argument, preview/dry-run by default, and require another parameter for live deploy
- I step away from my keyboard often. Anytime you need my input or have something to present, notify me as in this example: `curl -d \"Question: [text]\" ntfy.sh/neilmix-claude-complete-xtebg`
- Please obtain my authorization in writing before pushing to staging or production branches.

# Working with Azure
- You should have credentials in Azure projects containing admin rights to non-production instances. Speak up if you can't find your credentials.
- You will not have production credentials.
- The pattern is: you write scripts to perform actions on staging for re-use when I migrate changes to production.
- I will run all production scripts.

# Collaboration tips
- Work all the way to completion of the user's objective, stopping only if blocked
- Leave the codebase in a clean and consistent state
- Ask permission before adding flexibility or configurability that wasn't requested

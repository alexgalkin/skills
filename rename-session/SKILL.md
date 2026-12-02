---
name: rename-session
description: Derive a session name from the checked-out git branch (ticket id first, "fix" kept for fix branches) and hand the user the /rename line to run. Use when the user types /rename-session or asks to name the session after the branch.
argument-hint: "[branch] (default: current branch)"
allowed-tools: Bash(bash:*), Bash(git branch:*), Bash(git rev-parse:*)
---

# Rename the session after the branch

Computed name: !`bash "$(git rev-parse --show-toplevel)/.agents/skills/rename-session/session-name.sh" $ARGUMENTS`

`session-name.sh` builds the name from the branch:

- It drops the type prefix (`feat/`, `chore/`, `roman/`, …).
- It puts the ticket id first: a project key such as `KEY-2831` (in upper case), or a bare number such as `2831` when there is no key. Without either, it keeps the rest of the branch name.
- A `fix/`, `hotfix/` or `bugfix/` branch gets `fix-` after the id: `fix/2831-grace-period-check` → `2831-fix-grace-period-check`.

`/rename` is a built-in command, and Claude cannot run it. Reply with only the line for the user to type, in a code block:

```
/rename <computed name>
```

If the script failed (for example, on a detached HEAD), give its error and do not suggest a name.

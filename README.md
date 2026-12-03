# skills

Personal agent skills for Claude Code and other agents supported by the [skills CLI](https://skills.sh).

## Skills

| Skill | Description |
| --- | --- |
| [`commit-n-push`](commit-n-push/SKILL.md) | Commit the current working-tree changes (signed) and push them to the checked-out feature branch and its open PR. |
| [`rename-claude-session`](rename-claude-session/SKILL.md) | Derive a session name from the checked-out git branch (ticket id first, "fix" kept for fix branches) and hand back the `/rename` line to run. |

## Setup

Install with the [`skills`](https://github.com/vercel-labs/skills) CLI (requires Node.js):

```bash
# Install all skills from this repo into the current project (interactive)
npx skills add alexgalkin/skills

# Install one skill globally for Claude Code, no prompts
npx skills add alexgalkin/skills --skill commit-n-push -g -a claude-code -y

# List available skills without installing
npx skills add alexgalkin/skills --list
```

Then invoke it in Claude Code with `/commit-n-push [optional message hint]`.

Update installed skills with `npx skills update`.

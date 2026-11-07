# CLAUDE.md

## Commits

Always use conventional commits: `type(scope): short description`.

**Never** add `Co-Authored-By` or any other attribution to Claude in commits.

## Pull Requests

Use the PR title as the conventional commit subject line.

If the project has a PR template, use it. Fill it in minimally — one or two sentences maximum, no fluff. Omit any checklist items that don't apply.

To find the ticket reference, check in order:
1. The current git worktree name (e.g. a worktree at `OID-123` or `OID-123-some-description`).
2. The current tmux pane name (e.g. `OID-123-some-description` → ticket is `OID-123`).
3. If neither yields a ticket, omit the reference.

**Never** add any attribution to Claude in PRs.

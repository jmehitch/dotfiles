---
description: Snapshot of current sessions, branches, PRs, and outstanding work
---

Produce a concise dashboard of what I'm currently working on. Run the gathering commands in parallel where possible. Be terse — this is a glance view, not a report. Output only the dashboard, with no preamble or closing commentary.

## 1. Recent Claude sessions (across all projects)

List the 10 most recently modified session files:

```bash
ls -lt "${CLAUDE_CONFIG_DIR:-$HOME/.claude}"/projects/*/*.jsonl 2>/dev/null | head -10
```

For each, show: project (derived from parent dir name, with leading `-Users-jamie-` stripped), short session ID (first 8 chars), and modified time. Mark the current session if you can identify it.

For the most recent session per *distinct* project (not per file), extract the last user message for context — read the last ~50 lines of the jsonl and find the most recent `"type":"user"` entry, take the first 80 chars of `message.content` (or `message.content[0].text` if it's an array). Skip if extraction fails; don't error.

## 2. Open PRs (global, across all repos)

```bash
gh search prs --author "@me" --state open --json number,title,repository,isDraft,url,updatedAt --limit 30
```

Render as a table: repo · # · title (truncate ~60 chars) · draft? · updated (relative). Sort by updated desc.

## 3. Current repo state

Only if the working directory is inside a git repo. Run in parallel:

```bash
git rev-parse --show-toplevel
git branch --show-current
git status --short
git log --oneline @{u}.. 2>/dev/null   # unpushed commits, ignore error if no upstream
git rev-list --left-right --count HEAD...origin/main 2>/dev/null   # ahead/behind main
```

Show: repo path, branch, ahead/behind main, dirty file count, unpushed commit count + short list.

## 4. Output format

Use four markdown sections (`## Sessions`, `## Open PRs`, `## Current repo`, `## Actions`). Tables where tabular. It should read at a glance.

Finish with `## Actions` — a short bulleted list of outstanding things worth attention, inferred from the data above. Examples: draft PRs untouched for >2 weeks, branch with unpushed commits, dirty working tree on a non-feature branch. Skip the section if nothing stands out — don't pad.

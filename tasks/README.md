# Tasks

One file per piece of work bigger than a single obvious commit: a feature, an integration, a migration, a fix that
needs a plan. The file is written before the code, kept current while working, and closed when merged. It is the
brief for a person or for Claude Code: everything needed to do the work without asking.

- Name `NNN-<kebab-title>.md`, numbered in order, copied from [000-template.md](000-template.md). The branch is
  `feature/<kebab-title>` (or `fix/`), see the `branch` skill.
- Status in the file header: `todo` -> `in progress` -> `review` (MR open) -> `done` (merged) or `dropped` (with why).
- Tick the plan steps as they are done; add what was learned under "Notes", not in chat.
- A decision that is costly to reverse goes to `docs/adr/`, linked from the task.
- Done tasks stay as the record of why the code is the way it is; never delete one.

| Task | Title | Status |
|---|---|---|

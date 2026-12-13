---
name: totem
description: Preserve a project's best known working state and dated, shareable checkpoints in a totem/ directory while an AI agent implements or changes code. Use for non-trivial project work, milestones, experiments, handoffs, or when asked to keep a project history or package changes. Do not use for explanations or edits that do not touch a project.
---

# Totem

Totem maintains a portable project history alongside the working repository. It gives the agent a safe starting snapshot, numbered full-project checkpoints, one curated best-known version, and a concise dated change log.

## Core model

- `totem/main/` is the **best known, integrated project snapshot**. Treat it as the stable reference copy, not as a scratchpad. Never overwrite it casually.
- `totem/versions/<project>-<stack>/<NNN>/` contains **full snapshots** of meaningful work states, including experiments and intermediate milestones. Numbering starts at `001` within each project/stack group.
- `totem/changes/CHANGELOG.md` records the local date, version ID, whether a checkpoint was promoted, and a short factual summary.
- `totem/manifest.json` records project metadata and the last promoted version.
- A Totem snapshot is not a Git branch and does not replace Git. Do not create, switch, reset, or rewrite Git branches just to use Totem.

## When to use it

Use Totem by default before and during substantial implementation work. It is not necessary for a purely conversational answer or a tiny typo-only change unless the user asks for history. If the project already has a `totem/` folder, inspect and continue its existing structure; never reinitialize or overwrite its history.

## Workflow

### 1. Find the project root

1. Prefer the Git repository root when the project is in Git (`git rev-parse --show-toplevel`).
2. If it is not a Git repository, use the actual project root, not an arbitrary nested source folder.
3. Confirm that the root is the intended project before creating `totem/`.
4. Check whether `totem/` already exists. Preserve all existing snapshots and log entries.

### 2. Initialize once

If `totem/` does not exist, run the bundled helper using Python 3:

```bash
python3 "<TOTEM_SKILL_DIR>/scripts/totem.py" init --root "." --stack auto
```

On Windows, `python` may be used instead of `python3`.

Initialization creates `totem/main/` as a safe snapshot of the current project, plus the versions, changes, and manifest structure. It does not modify the working project. If `totem/main/` already exists, initialization must not replace it.

Resolve `<TOTEM_SKILL_DIR>` from the installed skill directory containing this `SKILL.md`; do not assume the skill lives inside the project being edited. If the bundled helper is unavailable, follow the directory and logging conventions in this file and copy the project carefully, excluding `.git`, `totem`, generated dependencies/build outputs, credentials, secrets, and symlinks.

### 3. Save checkpoints

Create a checkpoint after meaningful milestones, before risky refactors, or when an experiment should be preserved:

```bash
python3 "<TOTEM_SKILL_DIR>/scripts/totem.py" save \
  --root "." \
  --stack auto \
  --summary "Short factual description of the checkpoint"
```

Use a short, descriptive summary. The helper chooses the next zero-padded number (`001`, `002`, ...). Each numbered directory is a full snapshot, not a diff. Do not create checkpoints for every tiny edit; prefer coherent milestones.

### 4. Promote the best version

At the end of the task, inspect the changes and run the relevant tests, checks, or build commands. If the result is validated and is now the best integrated state, save it and promote it to `main`:

```bash
python3 "<TOTEM_SKILL_DIR>/scripts/totem.py" save \
  --root "." \
  --stack auto \
  --summary "Implemented the settings page and verified the test suite" \
  --promote
```

Promotion replaces `totem/main/` atomically with the selected snapshot. If checks fail, are incomplete, or the work is only an experiment, save without `--promote` and leave `main` untouched. Do not claim tests passed unless they were actually run and passed. If a previously saved checkpoint should be promoted later, use:

```bash
python3 "<TOTEM_SKILL_DIR>/scripts/totem.py" promote \
  --root "." \
  --version "<project>-<stack>/002"
```

Always use the exact group/version path printed by `save` or `status`.

### 5. Verify the archive and handoff

Use `status` to inspect the archive:

```bash
python3 "<TOTEM_SKILL_DIR>/scripts/totem.py" status --root "."

# Optional machine-readable output for automation
python3 "<TOTEM_SKILL_DIR>/scripts/totem.py" status --root "." --json
```

When the user asks for a shareable handoff, or an archive is clearly useful, create a ZIP:

```bash
python3 "<TOTEM_SKILL_DIR>/scripts/totem.py" package --root "."
```

The ZIP contains `main/`, all numbered snapshots, `changes/`, and `manifest.json`. It excludes its own `exports/` directory to avoid recursive archives. Tell the user the exact ZIP path and summarize the latest change-log entry.

## Safety and quality rules

- Never put credentials, `.env` secrets, API keys, private keys, tokens, or real user data into Totem snapshots. The helper excludes common secret file patterns and environment files by default; review any unusual credential locations before saving.
- `.env.example`, `.env.sample`, `.env.template`, and `.env.dist` are allowed because they should contain placeholders only. Verify this before including them.
- The helper skips `.git`, `totem`, common dependency/cache/build directories, and symlinks. Do not manually copy those into Totem.
- Do not delete, rename, or rewrite existing versions or change-log history. Do not silently replace `main` with an untested state.
- Do not save huge generated assets, downloaded datasets, compiled bundles, or dependency trees unless the user explicitly asks for them.
- Totem is a portable review/archive mechanism. Git remains the source of truth for collaboration, merges, diffs, and remote backup.
- Be transparent about skipped files, missing tests, and any snapshot limitations in the final handoff.

## Expected layout

```text
project-root/
├── totem/
│   ├── main/                         # best known integrated project snapshot
│   ├── versions/
│   │   └── myproject-javascript/
│   │       ├── 001/                  # full checkpoint
│   │       └── 002/                  # next full checkpoint
│   ├── changes/
│   │   └── CHANGELOG.md              # dated summaries
│   ├── exports/                      # generated ZIP handoffs (not nested in ZIPs)
│   └── manifest.json
├── src/
└── ...
```

## AI return note

Leave a compact handoff for the next AI session in `totem/AI_NOTE.md`.

```bash
python3 "<TOTEM_SKILL_DIR>/scripts/totem.py" note --root "." --text "Current goal: ...; changed: ...; next: ...; tests: ...; risks: ..."

# Append instead of replacing existing context
python3 "<TOTEM_SKILL_DIR>/scripts/totem.py" note --root "." --append --text "New finding: ..."
```

At the start of a later Totem session, read `totem/AI_NOTE.md` before planning. Replace or append only factual project state: unfinished goals, local decisions, known failures, exact rerun commands, and the latest checkpoint. Never use the note for secrets or credentials.

## Final response

When finishing work, state:

1. What changed (briefly).
2. Which checkpoint was saved.
3. Whether it was promoted to `totem/main/` and why.
4. Which tests/checks ran and their outcome.
5. The changelog and ZIP paths, if created.

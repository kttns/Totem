<div align="center">

<img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=30&pause=900&color=58A6FF&center=true&vCenter=true&width=560&lines=TOTEM;Project+memory+for+AI+agents;Safe+snapshots.+Clean+handoffs." alt="Totem typing animation" />

<br>

[![Skill](https://img.shields.io/badge/Skill-45_KB-58A6FF?style=flat-square&logo=openai&logoColor=white)](#install)
[![Python](https://img.shields.io/badge/Python-3.9+-3776AB?style=flat-square&logo=python&logoColor=white)](#requirements)
[![Dependencies](https://img.shields.io/badge/Dependencies-0-238636?style=flat-square&logo=python&logoColor=white)](#requirements)
[![History](https://img.shields.io/badge/History-Portable-161b22?style=flat-square&logo=git&logoColor=white)](#archive-layout)

**A reusable AI agent skill that remembers what worked, preserves experiments, and gives the next session clean context.**

</div>

---

## Save time. Recover context. Stop losing momentum.

<table>
<tr>
<td width="33%" align="center"><b>Minutes recovered</b><br>Skip re-reading the same repository after every restart or memory reset.</td>
<td width="33%" align="center"><b>Risk removed</b><br>Return to a known-good state before risky refactors.</td>
<td width="33%" align="center"><b>Gubanc avoided</b><br>Turn lost decisions and broken experiments into a dated handoff.</td>
</tr>
</table>

> **Time, energy, and debugging effort compound.** Totem turns “what did we change?” into a restorable snapshot, a few documented facts, and a short note for the next AI.

---

## How it works

```mermaid
flowchart LR
    A[Project] --> B[Init]
    B --> C[main: known-good baseline]
    A --> D[Save milestone]
    D --> E[versions: numbered checkpoints]
    E --> F[Verified result]
    F --> G[Promote to main]
    D --> H[AI_NOTE.md]
    H --> I[Next AI session]
```

<table>
<tr><td width="25%"><b>01 · Baseline</b></td><td>Initialize once and keep a safe starting snapshot.</td></tr>
<tr><td><b>02 · Checkpoints</b></td><td>Preserve meaningful work as numbered full-project snapshots.</td></tr>
<tr><td><b>03 · Promote</b></td><td>Replace <code>main/</code> only after verification succeeds.</td></tr>
<tr><td><b>04 · Remember</b></td><td>Leave a compact AI return note for the next session.</td></tr>
</table>

---

## Archive layout

```text
project-root/
└── totem/
    ├── main/                         # best-known validated snapshot
    ├── versions/
    │   └── myproject-python/
    │       ├── 001/
    │       └── 002/
    ├── changes/CHANGELOG.md         # dated factual change log
    ├── exports/                      # portable ZIP handoffs
    ├── AI_NOTE.md                    # context for the next AI session
    └── manifest.json                 # metadata and promotion state
```

The archive is a portable review mechanism. Git remains the source of truth for commits, merges, and remote collaboration.

---

## Install

### Download the complete GitHub package

The repository includes:

- `Totem.zip` - the ready-to-copy skill archive;
- `SKILL.md` - the complete AI instructions;
- `scripts/totem.py` - the cross-platform helper;
- `scripts/test_totem.py` - the regression tests;
- `install.ps1` - Windows setup for Codex or Claude Code;
- `README.md` - this setup and usage guide.

#### Option 1: Download and extract

1. Open the repository's **Code** menu on GitHub.
2. Download **ZIP** and extract it.
3. Open a terminal in the extracted folder.
4. Run the matching installer below.

#### Option 2: Clone

```bash
git clone <YOUR-GITHUB-REPOSITORY-URL>
cd totem
```

Replace `<YOUR-GITHUB-REPOSITORY-URL>` with the repository URL after GitHub publication.

### Codex

1. Copy this skill folder to `<your-project>/.agents/skills/totem/`.
2. Or copy it to `~/.agents/skills/totem/`.
3. Start or restart Codex, invoke `$totem`, or let Codex select it automatically.

### Claude Code

1. Copy this skill folder to `<your-project>/.claude/skills/totem/`.
2. Or copy it to `~/.claude/skills/totem/`.
3. Start Claude Code and invoke `/totem`.

### Automated installers

<details>
<summary><b>Windows PowerShell</b></summary>

From the extracted or cloned repository:

```powershell
# Install for the current project
.\install.ps1 -Target codex -Scope project
.\install.ps1 -Target claude -Scope project

# Install for all projects of the current Windows user
.\install.ps1 -Target codex -Scope personal
.\install.ps1 -Target claude -Scope personal
```

</details>

<details>
<summary><b>macOS or Linux</b></summary>

```bash
chmod +x ./install.sh
./install.sh codex project
./install.sh claude project

./install.sh codex personal
./install.sh claude personal
```

</details>

<details>
<summary><b>Windows personal paths</b></summary>

```text
Codex:       %USERPROFILE%\.agents\skills\totem\
Claude Code: %USERPROFILE%\.claude\skills\totem\
```

</details>

### Requirements

<table>
<tr><td>Python</td><td><code>3.9+</code></td></tr>
<tr><td>Third-party packages</td><td><b>None</b></td></tr>
<tr><td>Skill source size</td><td><b>~45 KB</b></td></tr>
<tr><td>Downloadable ZIP</td><td><b>Totem.zip · ~16 KB</b></td></tr>
<tr><td>Project archive size</td><td>Depends on the project after Totem exclusions</td></tr>
</table>

---

## Commands

```bash
# Initialize once
python scripts/totem.py init --root . --stack auto

# Save a milestone
python scripts/totem.py save --root . --stack auto --summary "Implemented search filters"

# Save and promote only a validated result
python scripts/totem.py save --root . --stack auto --summary "Tests pass" --promote

# Promote an existing checkpoint
python scripts/totem.py promote --root . --version "myproject-python/002"

# Inspect status, or use JSON for automation
python scripts/totem.py status --root .
python scripts/totem.py status --root . --json

# Leave context for the next AI session
python scripts/totem.py note --root . --text "Goal: finish settings; next: rerun tests; risk: migration pending"

# Append context instead of replacing it
python scripts/totem.py note --root . --append --text "Finding: the migration is now complete"

# Create a portable ZIP handoff
python scripts/totem.py package --root .
```

On Windows, use `python` when `python3` is not available.

---

## AI instructions included

The skill tells the AI to:

- find the actual project root and preserve existing Totem history;
- initialize only once and never overwrite `main/` casually;
- save meaningful checkpoints, not every tiny edit;
- promote only after checks succeed;
- leave factual context in `totem/AI_NOTE.md`;
- read that note before continuing after a new session or memory reset;
- exclude secrets, symlinks, Git metadata, dependencies, caches, and generated outputs.

<details>
<summary><b>Example AI return note</b></summary>

```markdown
# AI return note

> Updated: 2026-12-13T10:30:00+01:00

- Goal: complete checkout validation
- Changed: added card validation and narrowed the API error type
- Verified: settings tests pass
- Next: run the integration suite and update migration docs
- Risk: legacy export tests may expose a timezone assumption
- Checkpoint: myproject-python/003
```

</details>

---

## Safety

Totem skips Git metadata, the Totem archive itself, dependency/cache/build directories, symlinks, environment-secret files, credential patterns, and private-key formats. `.env.example`, `.env.sample`, `.env.template`, and `.env.dist` remain allowed. Unusual credential locations should still be reviewed manually.

<div align="center">

**Built for messy work, useful handoffs, and calmer returns.**

<img src="https://capsule-render.vercel.app/api?type=waving&height=120&section=footer&text=TOTEM&fontSize=36&fontColor=58A6FF&color=0:161b22,100:21262d" alt="Totem footer animation" />

</div>

# Add a Skill

Every folder in `skills/` is a skill. Adding one takes a folder and a `SKILL.md`.

## 1. Name it

The folder name is the skill name: lowercase letters, digits and hyphens, at most 64
characters, and not already used by another folder. Installed, the skill is
`lxagents-template:{skill-name}`.

| Folder | Skill |
|---|---|
| `skills/example-guide/` | `lxagents-template:example-guide` |
| `skills/commit-conventions/` | `lxagents-template:commit-conventions` |

## 2. Write it

`skills/commit-conventions/SKILL.md`:

```markdown
---
name: commit-conventions
description: Conventional Commits for this team's commit messages. Use it whenever you are about to write or review a commit message.
---

# Commit Conventions

…
```

`name` must equal the folder name. `description` is what an agent reads to decide whether to
use the skill, so say what it is **and when to use it**. Keep it on one line, at most 1024
characters, with no angle brackets.

Longer material can sit beside `SKILL.md`, for example in `skills/commit-conventions/references/`,
linked from the body.

## 3. List it

Add a row to the skill table in `README.md`, and an entry to `skills/auto/SKILL.md` with the skill's
title, id, description copied word for word, trigger, and untrigger. A skill never names another
skill: only `auto` lists them.

## 4. Check it

```bash
scripts/validate.sh
claude plugin validate .
```

`scripts/validate.sh` fails if the name and folder differ, the name is not kebab-case or too
long, the description is missing or too long, `auto` lacks the skill or carries a different
description, or another skill names a skill. To try the skill, start Claude Code with
`claude --plugin-dir .` and ask for something its description covers.

## Renaming or removing a skill

Anyone using `lxagents-template:{old-name}` loses it. Agree it with the owner first, and name the
old and new skill in the changelog.

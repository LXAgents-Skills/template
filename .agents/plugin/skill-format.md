---
name: Skill Format
description: The rules every skills/*/SKILL.md in this repository follows - folder and name, frontmatter, description as trigger, and body.
tags:
  - agents/domain
  - area/plugin
related:
  - "[[plugin-layout]]"
  - "[Add a Skill](../skills/add-a-skill/SKILL.md)"
source-paths:
  - skills/
  - scripts/validate.sh
updated: 2026-12-04
---

# Skill Format

Each skill is one folder under `skills/` holding a `SKILL.md`. `scripts/validate.sh` enforces the mechanical rules below.

## Name

- The folder name is the skill name, and `name:` in the frontmatter equals it. Checked by `scripts/validate.sh`.
- Lowercase kebab-case, `^[a-z0-9]+(-[a-z0-9]+)*$`, at most 64 characters. Checked by `scripts/validate.sh`.
- Name the skill after its one subject. Two skills never share a name, because the folder is the name.
- Renaming or removing a skill breaks every caller of `lxagents-template:{old-name}`. It needs the owner's approval and a line in the changelog naming the old and new names.

## Frontmatter

- Line 1 is `---`. Keys: `name` and `description`, each on one line.
- `description` is at most 1024 characters (checked) and contains no angle brackets.
- `description` says what the skill is and when to use it, written so it triggers reliably ("Use it whenever ..."). It is the only trigger: there is no hub file listing skills.

## Body

- One subject, complete on its own. If the skill needs a fact from elsewhere, it states that fact itself.
- A skill never names another skill or a path into another skill's folder; it states the fact it needs. Only `skills/auto/SKILL.md` lists skills, and `scripts/validate.sh` fails when another skill names one.
- Longer material goes in files beside `SKILL.md` (for example `skills/{skill-name}/references/{file}.md`), linked from the body with relative links.

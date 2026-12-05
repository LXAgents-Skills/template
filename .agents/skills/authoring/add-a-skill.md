---
name: Add a Skill
description: Add, rename, change, or remove a skill under skills/ in this repository. Use it whenever a skills/*/SKILL.md file or folder is created, edited, moved, or deleted.
tags:
  - agents/skill
  - area/plugin
related:
  - "[[skill-format]]"
  - "[[plugin-layout]]"
updated: 2026-12-04
---

# Add a Skill

Adds a skill to the `lxagents-template` plugin, or changes one, so that it validates and triggers.

## When to Use

- A new skill is needed, or an existing one under `skills/` is edited, renamed, or removed.

## Steps

1. Pick the name: lowercase kebab-case, at most 64 characters, not already a folder under `skills/`. Rules: [[skill-format]].
2. Create `skills/{skill-name}/SKILL.md`:
   ```markdown
   ---
   name: {skill-name}
   description: {What the skill is. Use it whenever {the condition that makes it needed}.}
   ---

   # {Skill Title}

   {Body: one subject, complete on its own.}
   ```
3. Put longer material beside it, for example `skills/{skill-name}/references/{file}.md`, linked from the body.
4. If the change renames or removes a skill, get the owner's approval first; it breaks `lxagents-template:{old-name}` for every user.
5. Update `README.md` (its skill table) and any `wiki/` page that lists skills.
6. Validate:
   ```bash
   scripts/validate.sh
   claude plugin validate .
   ```

## Verification

- `scripts/validate.sh` prints `OK: {n} skill(s) valid`.
- `claude plugin validate .` passes (the `ICON_MISSING` warning is accepted).
- To try it: `claude --plugin-dir .`, then ask for something the description covers.

## Troubleshooting

> [!failure] `name '...' must equal the folder name`
> The frontmatter `name` and the folder differ. Rename one so they match.

> [!failure] `description is missing`
> The description spans several lines or is absent. `scripts/validate.sh` reads one line only; keep it on one line.

## Related

- [[skill-format|Skill Format]]
- [[plugin-layout|Plugin Layout]]

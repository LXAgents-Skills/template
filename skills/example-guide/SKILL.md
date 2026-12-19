---
name: example-guide
description: Example skill that shows the folder, frontmatter and shape every skill in this plugin takes. Use it whenever you are trying out this plugin, are about to add, rename or edit a skill in this repository, or want to see how a skill here should be laid out before writing one. Replace it with the repository's own skills.
---

# Example Guide

This skill lives in `skills/example-guide/SKILL.md`. Its name, `example-guide`, is its folder
name, and the plugin's name is the namespace clients put in front of it.

Every skill in `skills/` follows the same shape:

* **One folder per skill**, named after the skill: lowercase kebab-case, at most 64
  characters. The folder holds `SKILL.md` and, when the skill needs them, files beside it
  (for example a `references/` folder the body points to).
* **Frontmatter** with `name` (equal to the folder name) and `description`, each on one line.
  The `description` is what an agent reads to decide whether to use the skill, so it says what
  the skill is and when to use it, not only what it is called. At most 1024 characters, no
  angle brackets.
* **One subject.** A skill is complete on its own and never names another skill. If it needs
  a fact from elsewhere, it states that fact in a sentence of its own.
* **One entry in `skills/auto/SKILL.md`**, the index every session reads: title, id,
  description copied from the skill, trigger, untrigger. `auto` is the only skill that
  lists others.

Delete this skill when the repository has its own skills.

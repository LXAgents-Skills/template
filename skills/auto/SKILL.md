---
name: auto
description: The index of every skill in the lxagents-template plugin - title, id, description, trigger and untrigger - read at the start of every session so each skill is read only when its trigger is true and its untrigger is false. Use this skill at the start of every session, before choosing which skill to read, and whenever a skill in this plugin is added, renamed, redescribed or removed.
---

# Auto

This plugin is the starter for new skill repositories. It is active in every session.

Every skill in this plugin stands alone and never names another. This index is the one place
that lists them together. Read a skill from where it is installed when its trigger is true
and its untrigger is false, and never copy its content anywhere.

## Skills

### Example Guide

- **Id:** `lxagents-template:example-guide`
- **Description:** Example skill that shows the folder, frontmatter and shape every skill in this plugin takes. Use it whenever you are trying out this plugin, are about to add, rename or edit a skill in this repository, or want to see how a skill here should be laid out before writing one. Replace it with the repository's own skills.
- **Trigger:** You are trying out this plugin, are about to add, rename or edit a skill in this repository, or want to see how a skill here should be laid out before writing one.
- **Untrigger:** The repository already has its own skills and you are not adding or editing one.

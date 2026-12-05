# Create a New Repository from the Template

How to start a new skill repository without writing it from scratch. The result is a Claude
Code plugin and marketplace with the validator, agent docs and an example skill already in
place.

## Once: mark this repository as a template

In the template repository on GitHub: **Settings → General → Template repository**, tick the
box. Without it, step 1 has no **Use this template** button.

## 1. Create the repository

On the template's GitHub page, **Use this template → Create a new repository**. Pick the
organization and the name. The plugin will be named after the organization's first word and
the repository: `LXAgents-Skills` + `my-skills` gives `lxagents-my-skills`.

## 2. Clone it

```bash
git clone https://github.com/<Org>/<repo>.git && cd <repo>
```

## 3. Rename it

```bash
scripts/init.sh --org <Org> --repo <repo>
scripts/init.sh --org <Org> --repo <repo> --description "One line on what these skills are."
```

It:

* renames the plugin in `.claude-plugin/plugin.json` and `marketplace.json`: name, display
  name, repository URL, description, owner and keywords (the version stays `0.0.0`);
* replaces `LXAgents-Skills/template` and the plugin name in every markdown file;
* removes this guide, the template's version doc, every `<!-- template-only -->` block, the
  template's release notes (`wiki/logs/`), and its history and decisions;
* writes a fresh `.agents/` state, history index with one "initialize from template" entry,
  and decisions index;
* runs `scripts/validate.sh`.

It refuses to run when a git remote points at the template itself, unless `--force`. Running
it again with the same flags reports "already initialized" and changes nothing.

Then review `git diff`, and run `claude plugin validate .`.

## 4. Make it yours

1. Replace `skills/example-guide/` with your own skills — see [Add a skill](add-a-skill.md).
2. Rewrite `README.md` and `wiki/information/overview.md` for what the skills are.
3. Run `scripts/validate.sh` and `claude plugin validate .`.

## 5. Commit it on the usual branches

The rename is the new repository's first plan: `plan/{slug}` for the record, `feat/…` for the
rename and skills, and `release/{version}` for the first release. The template is at `0.0.0`
and never moves, so the new repository's first release is the first version it has; the owner
picks it.

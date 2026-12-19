# LXAgents-Skills/template

A Claude Code plugin of Agent Skills: every folder in `skills/` is one skill, with its own
`SKILL.md`. The repository is also its own one-plugin marketplace.

- **Plugin:** `lxagents-template`
- **Skills:** namespaced as `lxagents-template:{skill-name}`

<!-- template-only -->
**This is the template for new LXAgents-Skills skill repositories.** Create a repository from
it on GitHub, then run `scripts/init.sh --org <Org> --repo <repo>` — see
[Create a new repository](wiki/guides/create-a-new-repository.md).
The template itself stays at version `0.0.0`, so every new repository starts from there.
Release notes: [`wiki/logs/0/0/0/CHANGELOG.md`](wiki/logs/0/0/0/CHANGELOG.md).
<!-- /template-only -->

## Install

In Claude Code:

```text
/plugin install lxagents-template --marketplace LXAgents-Skills/template
```

Or from a clone:

```bash
git clone https://github.com/LXAgents-Skills/template lxagents-template
claude --plugin-dir ./lxagents-template
```

See [Install by git clone](wiki/guides/install-by-git-clone.md).

## Skills

| Skill | Use it when |
|---|---|
| `auto` | Every session: the index of every skill with its trigger and untrigger, printed at session start. |
| `example-guide` | You are trying out this plugin, or want to see the shape every skill here takes. |

Each skill's `description` says when to use it, so an agent picks it up on its own.

## Check it

```bash
scripts/validate.sh
claude plugin validate .
```

## Documentation

- [Overview](wiki/information/overview.md) · [Architecture](wiki/information/architecture.md)
- [Install by git clone](wiki/guides/install-by-git-clone.md)
- [Add a skill](wiki/guides/add-a-skill.md)
- Agents: [`AGENTS.md`](AGENTS.md)

## Licence

MIT — see [`LICENSE`](LICENSE).

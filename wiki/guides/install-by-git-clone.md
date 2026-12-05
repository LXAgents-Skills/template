# Install by Git Clone

The plugin is plain files: there is nothing to build. Install it from its marketplace, or from
a clone.

## From the marketplace

In Claude Code:

```text
/plugin install lxagents-template --marketplace LXAgents-Skills/template
```

Or in two steps:

```text
/plugin marketplace add LXAgents-Skills/template
/plugin install lxagents-template@lxagents-template
```

## From a clone

bash:

```bash
git clone https://github.com/LXAgents-Skills/template lxagents-template
claude --plugin-dir ./lxagents-template
```

PowerShell:

```powershell
git clone https://github.com/LXAgents-Skills/template lxagents-template; claude --plugin-dir .\lxagents-template
```

`--plugin-dir` loads the plugin for that session. To update, `git pull` in the clone and start
a new session.

## Check it

Skills are listed as `lxagents-template:{skill-name}`. A plugin added mid-session appears only
after the session restarts.

Other agents that read Agent Skills can use the `skills/` folders directly: each is a standard
`SKILL.md` folder.

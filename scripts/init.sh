#!/usr/bin/env bash
# Turn a fresh copy of the LXAgents-Skills/template repository into a new skill repository.
#
#   scripts/init.sh --org <Org> --repo <repo> [--description <text>] [--force]
#
# It renames the plugin in .claude-plugin/, replaces the template's name and slug in every
# markdown file, drops every <!-- template-only --> ... <!-- /template-only --> block, removes
# the template's own version doc, history, decisions and release notes, and starts a fresh
# .agents/ state, history and decisions skeleton. Running it again with the same flags changes
# nothing. It refuses to run on the template itself unless --force is given.
set -eu

TEMPLATE_SLUG='LXAgents-Skills/template'
TEMPLATE_PLUGIN='lxagents-template'
TEMPLATE_DISPLAY='LXAgents Template'
TEMPLATE_OWNER='LXAgents'

# Files and folders that are true only of the template.
TEMPLATE_ONLY='wiki/guides/create-a-new-repository.md .agents/template wiki/logs'

usage() {
  cat <<'EOF'
Usage: scripts/init.sh --org <Org> --repo <repo> [options]

  --org <Org>           GitHub organization, e.g. LXAgents-Skills
  --repo <repo>         repository name, e.g. my-skills
  --description <text>  one-line plugin description; default: "Agent skills from <Org>/<repo>."
  --force               run even though a git remote points at the template itself
  --help                show this help

The plugin is named "<first word of Org>-<repo>" in lowercase (LXAgents-Skills + my-skills
gives lxagents-my-skills). Run it once on a clean working tree, then review `git diff`.
EOF
}

die() { echo "init: $*" >&2; exit 1; }

org='' repo='' description='' force=0
while [ $# -gt 0 ]; do
  case $1 in
    --org) [ $# -ge 2 ] || die "--org needs a value"; org=$2; shift 2 ;;
    --org=*) org=${1#*=}; shift ;;
    --repo) [ $# -ge 2 ] || die "--repo needs a value"; repo=$2; shift 2 ;;
    --repo=*) repo=${1#*=}; shift ;;
    --description) [ $# -ge 2 ] || die "--description needs a value"; description=$2; shift 2 ;;
    --description=*) description=${1#*=}; shift ;;
    --force) force=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) die "unknown argument: $1 (see --help)" ;;
  esac
done

[ -n "$org" ] && [ -n "$repo" ] || { usage >&2; exit 2; }
for value in "$org" "$repo"; do
  case $value in
    [!A-Za-z0-9]*|*[!A-Za-z0-9._-]*) die "'$value' is not a GitHub name: letters, digits, '.', '_' and '-', starting with a letter or digit" ;;
  esac
done
case $description in
  *'
'*) die "--description must be one line" ;;
esac

cd "$(dirname "$0")/.."

brand=$(printf '%s' "$org" | sed 's/[^A-Za-z0-9].*$//')
plugin=$(printf '%s-%s' "$brand" "$repo" | tr 'A-Z' 'a-z')
display="$brand $(printf '%s\n' "$repo" | tr -c 'A-Za-z0-9\n' ' ' | awk '{ for (i = 1; i <= NF; i++) $i = toupper(substr($i, 1, 1)) substr($i, 2); print }')"
slug="$org/$repo"
url="https://github.com/$slug"
[ -n "$description" ] || description="Agent skills from $slug."
today=$(date +%F)

# Refuse anything but a fresh copy of the template.
[ -f .claude-plugin/plugin.json ] || die ".claude-plugin/plugin.json is missing: run this from a copy of the template"
current=$(sed -n 's/^  "name": *"\([^"]*\)".*$/\1/p' .claude-plugin/plugin.json | head -n1)
if [ "$current" = "$plugin" ]; then
  echo "init: already initialized as $plugin; nothing to do."
  exit 0
fi
[ "$current" = "$TEMPLATE_PLUGIN" ] || die "plugin.json names '$current', not '$TEMPLATE_PLUGIN': this is not a fresh copy of the template"
[ "$plugin" != "$TEMPLATE_PLUGIN" ] || die "--org and --repo name the template itself"
if [ "$force" -eq 0 ] && git remote -v 2>/dev/null | grep -Eiq "[/:]$TEMPLATE_SLUG(\\.git)?[[:space:]]"; then
  die "a git remote points at $TEMPLATE_SLUG, so this is the template itself. Pass --force to rename it anyway."
fi

# Escape a value for the replacement side of a sed s|||, and for a JSON string.
sed_value() { printf '%s' "$1" | sed -e 's/[\\|&]/\\&/g'; }
json_value() { printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g'; }

# Run a filter over a file and write the result back only if it changed (keeps permissions).
rewrite() {
  file=$1; shift
  tmp="$file.init-tmp"
  "$@" < "$file" > "$tmp" || { rm -f "$tmp"; die "$file: rewrite failed"; }
  if cmp -s "$file" "$tmp"; then rm -f "$tmp"; else cat "$tmp" > "$file"; rm -f "$tmp"; echo "  edited   $file"; fi
}

# Drop template-only blocks. Each marker sits on a line of its own.
strip_template_only() {
  awk '
    /^[[:space:]]*<!-- template-only -->[[:space:]]*$/ { skip = 1; next }
    /^[[:space:]]*<!-- \/template-only -->[[:space:]]*$/ { skip = 0; joined = 1; next }
    skip { next }
    joined && blank && /^[[:space:]]*$/ { next }
    { print; joined = 0; blank = ($0 ~ /^[[:space:]]*$/) }
    END { if (skip) exit 3 }
  '
}

s_slug=$(sed_value "$slug")
s_plugin=$(sed_value "$plugin")
s_display=$(sed_value "$display")
s_url=$(sed_value "$url")
s_repo=$(sed_value "$repo")
rename_md() {
  sed -e "s|$TEMPLATE_SLUG|$s_slug|g" \
      -e "s|$TEMPLATE_PLUGIN|$s_plugin|g" \
      -e "s|$TEMPLATE_DISPLAY|$s_display|g"
}
md_pass() { rename_md | strip_template_only; }

j_desc=$(sed_value "$(json_value "$description")")
j_display=$(sed_value "$(json_value "$display")")
j_brand=$(sed_value "$(json_value "$brand")")
j_brand_lower=$(printf '%s' "$j_brand" | tr 'A-Z' 'a-z')
rename_json() {
  sed -e "s|https://github.com/$TEMPLATE_SLUG|$s_url|g" \
      -e "s|\"$TEMPLATE_PLUGIN\"|\"$s_plugin\"|g" \
      -e "s|\"$TEMPLATE_DISPLAY\"|\"$j_display\"|g" \
      -e "s|\"name\": \"$TEMPLATE_OWNER\"|\"name\": \"$j_brand\"|g" \
      -e "s|^\\([[:space:]]*\"description\": \\)\".*\"\\(,\\{0,1\\}\\)\$|\\1\"$j_desc\"\\2|" \
      -e "/\"keywords\"/ s|\"lxagents\"|\"$j_brand_lower\"|" \
      -e "/\"keywords\"/ s|\"template\"|\"$s_repo\"|"
}

echo "Renaming $TEMPLATE_SLUG -> $slug (plugin $TEMPLATE_PLUGIN -> $plugin)"

# 1. Remove what is true only of the template, and the template's own history.
for path in $TEMPLATE_ONLY; do
  if [ -e "$path" ]; then rm -rf "$path"; echo "  removed  $path"; fi
done
for path in .agents/history/[0-9]*/ .agents/decisions/[0-9]*.md; do
  if [ -e "$path" ]; then rm -rf "$path"; echo "  removed  $path"; fi
done

# 2. Rename and strip every markdown file outside .git/ and scripts/.
find . -name '*.md' -type f ! -path './.git/*' ! -path './scripts/*' | sort | while IFS= read -r file; do
  rewrite "$file" md_pass
done

# 3. Start a fresh state, history and decisions skeleton.
mkdir -p .agents/state .agents/decisions ".agents/history/$(date +%Y)/$(date +%m)"
entry=".agents/history/$(date +%Y)/$(date +%m)/$today-initialize-from-template.md"

cat > .agents/state/project-status.md <<EOF
---
name: Project Status
description: Current state of the repository, including implemented capabilities, validation health, and versions, as last verified.
tags:
  - agents/state
updated: $today
---

# Project Status

> [!abstract] Snapshot
> \`$slug\` was created from \`$TEMPLATE_SLUG\` on $today and renamed by \`scripts/init.sh\`. It is the Claude Code plugin \`$plugin\` at version \`0.0.0\`, still holding the template's example skill.

## Implemented Capabilities

- \`skills/example-guide/\`: the template's example skill, to be replaced, see [[plugin-layout]]

## Build and Test Health

| Check | Command | Last Result | Verified |
|-------|---------|-------------|----------|
| Manifests, skills and agent docs | \`scripts/validate.sh\` | @RESULT@ | $today |

## Versions and Environment

- Plugin version \`0.0.0\`, in \`.claude-plugin/plugin.json\`. Nothing is built; \`scripts/*.sh\` need bash, and \`scripts/validate.sh\` uses \`python3\` or \`node\` for its JSON check.

## Last Change

- [[$today-initialize-from-template|Initialize from Template]]
EOF

cat > .agents/state/open-work.md <<EOF
---
name: Open Work
description: Work that is in progress or planned for this repository, with the evidence for each item.
tags:
  - agents/state
updated: $today
---

# Open Work

## Planned

- [ ] Replace \`skills/example-guide/\` with this repository's own skills, and rewrite \`README.md\` and \`wiki/information/overview.md\` for them: evidence: [[$today-initialize-from-template]]
EOF

cat > .agents/state/known-issues.md <<EOF
---
name: Known Issues
description: Known bugs, limitations, and technical debt currently present in the repository.
tags:
  - agents/state
updated: $today
---

# Known Issues

## No Plugin Icon ^no-icon

- **Where:** \`.claude-plugin/\`
- **Symptom:** \`claude plugin validate .\` warns \`ICON_MISSING\`.
- **Workaround:** None needed; the warning does not fail validation.
- **Evidence:** \`claude plugin validate .\` output
EOF

cat > .agents/history/history-index.md <<EOF
---
name: History Index
description: Reverse-chronological index of all change records for this repository.
tags:
  - agents/history
updated: $today
---

# History Index

## $(date +%Y)

- $today: [[$today-initialize-from-template|Initialize from Template]]
EOF

cat > .agents/decisions/decisions-index.md <<EOF
---
name: Decisions Index
description: Index of significant technical decisions recorded for this repository, in numeric order with their status.
tags:
  - agents/decision
updated: $today
---

# Decisions Index

No decisions are recorded yet.
EOF

cat > "$entry" <<EOF
---
name: $today Initialize from Template
description: Created this repository from $TEMPLATE_SLUG and renamed it to $slug with scripts/init.sh.
tags:
  - agents/history
  - area/plugin
date: $today
related:
  - "[[project-status]]"
---

# $today Initialize from Template

## Summary

This repository was created from \`$TEMPLATE_SLUG\` and renamed by \`scripts/init.sh --org $org --repo $repo\`. It is the plugin \`$plugin\` at version \`0.0.0\`, with the template's example skill.

## Changes

- \`.claude-plugin/plugin.json\`, \`.claude-plugin/marketplace.json\`: name \`$plugin\`, display name, repository URL, description, owner.
- Every markdown file: \`$TEMPLATE_SLUG\` became \`$slug\`, \`$TEMPLATE_PLUGIN\` became \`$plugin\`; template-only blocks removed.
- Removed the template's own files: \`wiki/guides/create-a-new-repository.md\`, \`.agents/template/\`, \`wiki/logs/\`, and the template's history entries and decisions.
- \`.agents/state/\`, \`.agents/history/history-index.md\`, \`.agents/decisions/decisions-index.md\`: started fresh.

## Verification

- \`scripts/validate.sh\`: @RESULT@

## Agent Docs Updated

- [[project-status]], [[open-work]], [[known-issues]], [[history-index]], [[decisions-index]]: started fresh.

## Follow-ups

- [ ] Replace the example skill with this repository's own skills, also in [[open-work]]
EOF
echo "  wrote    .agents/state/, .agents/history/history-index.md, .agents/decisions/decisions-index.md, $entry"

# 4. The manifests last, so an interrupted run is simply run again.
rewrite .claude-plugin/marketplace.json rename_json
rewrite .claude-plugin/plugin.json rename_json

# 5. Validate, and record the result.
if scripts/validate.sh; then result='pass'; status=0; else result='fail'; status=1; fi
for file in .agents/state/project-status.md "$entry"; do
  rewrite "$file" sed -e "s|@RESULT@|$result|" >/dev/null
done

if [ "$status" -eq 0 ]; then
  echo "Done. Review \`git diff\`, then replace skills/example-guide/ with your own skills."
else
  echo "init: renamed, but scripts/validate.sh failed; fix the lines above." >&2
fi
exit "$status"

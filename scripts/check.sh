#!/bin/sh
# Checks to run before committing, and on every push (.github/workflows/check.yml). Needs python3; runs Claude Code's
# own validator too when `claude` is installed.
set -eu
cd "$(dirname "$0")/.."
fail=0
say() { printf '%s\n' "$*"; }

# Every manifest parses, and the versions match: installs only update when `version` changes, in each of them.
python3 - <<'PY' || fail=1
import json, sys
files = [".claude-plugin/plugin.json", ".claude-plugin/marketplace.json", ".cursor-plugin/plugin.json", "plugin.json", "mcp.json", ".mcp.json", ".agents/plugins/marketplace.json", "gemini-extension.json"]
data = {}
for f in files:
    try:
        data[f] = json.load(open(f))
    except Exception as e:
        sys.exit(f"{f} doesn't parse: {e}")
versions = {f: data[f]["version"] for f in (".claude-plugin/plugin.json", ".cursor-plugin/plugin.json", "plugin.json", "gemini-extension.json")}
if len(set(versions.values())) != 1:
    sys.exit(f"Versions differ: {versions}")
hooked = [f for f in versions if "hooks" in data[f]]
if hooked:
    sys.exit(f"Manifests with hooks, which the plugin directories refuse: {hooked}")
urls = {data[".mcp.json"]["mcpServers"]["Fullsight"]["url"], data["mcp.json"]["mcpServers"]["fullsight"]["url"], data[".cursor-plugin/plugin.json"]["mcpServers"]["Fullsight"]["url"], data["gemini-extension.json"]["mcpServers"]["fullsight"]["httpUrl"]}
if urls != {"https://fullsight.app/api/mcp"}:
    sys.exit(f"The MCP server addresses differ: {urls}")
# Codex refuses a server entry with any other field ("unknown field"), and then never starts it or offers to sign in.
extra = set(data["mcp.json"]["mcpServers"]["fullsight"]) - {"type", "url", "headers"}
if extra:
    sys.exit(f"mcp.json's server has fields Codex rejects: {sorted(extra)}")
print(f"manifests: ok (version {versions['plugin.json']})")
PY

# The plugin runs no code on people's machines (SECURITY.md says so), and both Anthropic's and OpenAI's directories
# refuse command hooks. Every tool loads hooks/ by default.
if [ -e hooks ]; then say "hooks/ exists: the plugin has no hooks"; fail=1; else say "no hooks: ok"; fi

# Every skill has frontmatter with a name matching its folder, and a description.
for f in skills/*/SKILL.md; do
  dir=$(basename "$(dirname "$f")")
  name=$(awk 'NR==1 && $0!="---"{exit} NR>1 && $0=="---"{exit} /^name:/{sub(/^name:[ \t]*/,""); print; exit}' "$f")
  grep -q '^description:' "$f" || { say "$f has no description"; fail=1; }
  [ "$name" = "$dir" ] || { say "$f: name '$name' doesn't match its folder '$dir'"; fail=1; }
done
say "skills: checked $(ls skills | wc -l | tr -d ' ')"

# get-started has the sign-in steps for each tool, and every other skill points to it, so there's one copy to keep right.
signin='in Claude Code, run `/mcp` and choose `plugin:fullsight:Fullsight`; in the Claude app, open Fullsight in Customize › Plugins and connect it under Connectors; in Grok Build (formerly Cursor), open Customize, find Fullsight under MCPs and sign in, or in the `grok` terminal tool, run `/mcps`, choose Fullsight and press `i`; in Gemini CLI, run `/mcp auth fullsight`; in Codex, run `codex mcp login fullsight` or sign in from the plugin'"'"'s settings; in ChatGPT, sign in from the plugin'"'"'s settings.'
pointer='follow the `get-started` skill to help them sign in, then try again.'
for f in skills/*/SKILL.md; do
  if [ "$f" = skills/get-started/SKILL.md ]; then want=$signin; else want=$pointer; fi
  grep -qF "$want" "$f" || { say "$f doesn't say how to sign in (see skills/get-started/SKILL.md and skills/inbox/SKILL.md)"; fail=1; }
done

# A skill that names another one names one that exists.
for name in $(grep -ohE '`[a-z-]+` (or `[a-z-]+` )?skill|`[a-z]+-[a-z-]+` steps' skills/*/SKILL.md | grep -oE '`[a-z-]+`' | tr -d '`' | sort -u); do
  [ -f "skills/$name/SKILL.md" ] || { say "A skill points to '$name', which doesn't exist"; fail=1; }
done

if command -v claude >/dev/null 2>&1; then
  claude plugin validate --strict .claude-plugin/plugin.json >/dev/null 2>&1 && say "claude plugin validate: ok" || { claude plugin validate --strict .claude-plugin/plugin.json; fail=1; }
  claude plugin validate . >/dev/null 2>&1 && say "marketplace: ok" || { claude plugin validate .; fail=1; }
else
  say "claude isn't installed: skipped claude plugin validate"
fi

[ "$fail" = 0 ] && say "All checks passed." || { say "Checks failed."; exit 1; }

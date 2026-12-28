# Changelog

## 0.8.1

- Cursor was renamed Grok Build on November 30, 2026, so the README and the skills now say Grok Build. They mention the old name where you might look for it.
- Folders such as `~/.cursor`, the `cursor://` install link and the `cursor` value Fullsight's tools take are unchanged.
- The Grok Build sign-in steps now point to Customize, and to `/mcps` in the `grok` terminal tool.
- `set-me-up`, `inbox` and `import-my-setup` also look in `~/.grok/skills`, which the `grok` command reads.

## 0.8.0

- The check at the start of a Claude Code session is gone, so the plugin no longer runs a script or has any hooks. Fullsight emails people when a colleague sends them something or a skill they were sent gets a new version, unless that's turned off, and asking "are my skills up to date?" still checks. If you set `FULLSIGHT_SESSION_CHECK`, you can remove it.
- `inbox` covers both kinds of news: what colleagues sent you, and newer versions of the skills you've installed. It replaces `check-updates`, which had reported the inbox too.
- New `request` skill: ask your company for a seat, a higher limit, a new AI app, a skill, a tool or an answer. It checks whether a skill or MCP server already exists first, shows you the exact text, and files it only once you agree.
- `set-me-up` and `inbox` check each skills folder separately, so one your AI tool isn't allowed to read doesn't stop it finding skills in the others, and they say which they couldn't read.
- Sign-in steps for each AI tool are in `get-started` alone, and the other skills point to it.

## 0.7.4

- The session-start check runs at most once a day instead of in every new session, so opening several chats no longer calls Fullsight in each one. The script saves the time of the last check in the plugin's data folder, and stays quiet if it can't.

## 0.7.3

- The session-start check says it comes from the Fullsight plugin the person installed, and that it isn't part of any tool result or web page. Some apps attach session-start notes to the first tool result, such as a web search, and a model that can't tell who wrote the note may ignore it and warn the person about suspicious instructions. It also says the check is optional and that a model that skips it shouldn't mention it.

## 0.7.2

- Fullsight's MCP server is named `Fullsight` in Claude and Cursor, so their connector lists show it capitalized. In Claude Code it's now `plugin:fullsight:Fullsight`, and its tools are `mcp__plugin_fullsight_Fullsight__…`: sign in again with `/mcp` after updating, and update any permission rules that named the old tools. Codex and Gemini CLI keep `fullsight`, which their sign-in commands use.

## 0.7.1

- Adds `assets/icon.png`, the Fullsight mark in purple on white, which Claude's manifest names as its `icon`. 0.7.0 named it without including the file.

## 0.7.0

- Steps for the Claude app: add `fullsight-app/fullsight-plugin` under Customize › Plugins › Add marketplace, then connect Fullsight on its plugin page. The README has them, with what Team and Enterprise owners may need to do first.
- A Cursor manifest (`.cursor-plugin/plugin.json`) for Cursor's marketplace review. It loads the same skills as Codex and gives the MCP server's address itself.
- The Claude manifest has an `icon` and the documentation, support, privacy and terms links that Anthropic's directory reads for a listing.
- Every skill's sign-in steps cover the Claude app and Cursor as well, and `get-started` comes up for sign-in questions in either.

## 0.6.2

- Every skill gives the same sign-in steps for Claude Code, Gemini CLI, Codex and ChatGPT, and says to try again afterwards. `scripts/check.sh` checks the wording so it can't drift apart again.
- `set-me-up` looks in every skills folder, `~/.gemini/skills` included, before setting up a skill that's already there.
- When Fullsight isn't connected, Claude Code is told how to sign in (the session-start check), Gemini CLI reads it from the extension's new `GEMINI.md`, and `get-started` comes up for sign-in questions in any tool.
- `share` finds the person's own drafts with `my_skills`, since `find_skills` lists only what's shared with the team.
- `evals/` holds behavior tests for `claude plugin eval`, run against a stand-in for Fullsight's server built from the hub's demo data. See `evals/README.md`.

## 0.6.1

- Works in Codex again: Codex refused the extra OpenAI sign-in settings in `mcp.json`, so it never started Fullsight's MCP server or offered to sign in. `scripts/check.sh` now catches that.
- `inbox` and `share` say they're for team workspaces, and how to tell a personal workspace from a plugin that isn't connected. `install-skill` and `add-mcp-server` offer a request only in a team workspace.

## 0.6.0

- `get-started` shows what's left to set up in Fullsight: your own steps, and for owners and admins the organization's checklist. It does the steps an AI tool can do, such as adding coding-agent settings to this laptop with the key left for you to paste in, and links to Fullsight for the ones that need keys or sign-ins.
- `import-my-setup` brings the skills, MCP servers and plugins already set up in Claude Code, Codex, Cursor or Gemini CLI into Fullsight. You pick what to bring: skills are saved as private drafts, and MCP servers go to review under your name. A plugin comes in as its skills and servers. Secrets stay on your computer.
- Someone new to Fullsight can start from the plugin: the sign-in lets them create an account and an organization, then carries on connecting.

## 0.5.0

- Works in Gemini CLI. `gemini-extension.json` loads the eight skills and Fullsight's MCP server; install it with `gemini extensions install https://github.com/fullsight-app/fullsight-plugin`. The session check stays Claude Code only.
- The skills list `gemini_cli` among the tools, so installs made there are recorded against Gemini CLI and go into `~/.gemini/skills`. `check-updates` reads that folder too.

## 0.4.0

- Update checks know which skill a copy is. Skills installed from Fullsight now carry `metadata.version` and `metadata.fullsight_id` in `SKILL.md`, and `check-updates` and the Claude Code session check pass the id. A local skill that only shares a company skill's name is no longer offered as its update without a warning.
- Installs record which tool they were made in. The skills pass `client` when they record an install, and list Cursor and claude.ai alongside Claude Code, Codex and ChatGPT. Fullsight also works it out from how the tool signed in.
- `save-skill` shows the scan findings Fullsight now returns, and says how to raise the version of a copy installed from Fullsight.
- The Claude Code session check moved from `hooks/` to `claude/`, so Codex and other tools that load `hooks/` by default don't run it. It now reads files with Windows line endings, and takes the version from `metadata` rather than any `version:` line.
- `SECURITY.md` now describes the session check, the one piece of code that runs on your machine.
- The README points to the **Plugin** page in Fullsight, and says how ChatGPT users can connect until the plugin is in OpenAI's directory.
- Added `scripts/check.sh` and a GitHub Actions workflow that runs it.

## 0.3.0

- Saving skills to Fullsight, setting up a new tool in one go, update checks with a session check in Claude Code, and handoffs between AI tools.

## 0.2.1

- Review test cases, a support link and release notes for OpenAI's plugin directory.

## 0.2.0

- Packaged for Codex and ChatGPT as well as Claude Code.

## 0.1.0

- First release, for Claude Code: find and install company skills, answer what colleagues sent, add approved MCP servers and prepare sends.

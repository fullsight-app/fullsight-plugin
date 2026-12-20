# Security

If you find a security problem in this plugin or in Fullsight, please email [support@fullsight.app](mailto:support@fullsight.app) before telling anyone else, with what you found and how to reproduce it. The same contact is at [fullsight.app/.well-known/security.txt](https://fullsight.app/.well-known/security.txt).

The only code in the plugin that runs on your machine is `claude/session-start.sh`, which Claude Code runs when a session starts. Cowork sessions on your computer may run it too, since they load a plugin's hooks. It reads the name, version and Fullsight id from the `SKILL.md` of each skill in `~/.claude/skills` and the project's `.claude/skills`, and prints them for Claude, at most once a day. It makes no network calls. The only thing it writes is the time of the last check, in the plugin's data folder. Set `FULLSIGHT_SESSION_CHECK=off` to turn it off. Codex, Cursor, Gemini CLI and ChatGPT don't run it.

Everything else is skills (instructions) and the address of Fullsight's MCP server, which signs in as you through your browser.

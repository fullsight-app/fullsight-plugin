---
name: get-started
description: Get going with Fullsight - what's left for the person to set up and, for owners and admins, the organization's setup checklist, doing the steps an AI tool can do and linking to the rest. Use when the person is new to Fullsight, just created their organization, asks how to get started, what's left to set up, or how to set up Fullsight for their company. Also use when they ask how to connect or sign in to Fullsight in any AI tool (Claude Code, the Claude app, Codex, Grok Build (formerly Cursor), Gemini CLI, ChatGPT), or when Fullsight's tools are missing or say they aren't signed in.
---

# Get started with Fullsight

The tools come from the `fullsight` MCP server in this plugin. If they aren't available, or a call says the person isn't signed in, ask them to connect Fullsight and sign in: in Claude Code, run `/mcp` and choose `plugin:fullsight:Fullsight`; in the Claude app, open Fullsight in Customize › Plugins and connect it under Connectors; in Grok Build (formerly Cursor), open Customize, find Fullsight under MCPs and sign in, or in the `grok` terminal tool, run `/mcps`, choose Fullsight and press `i`; in Gemini CLI, run `/mcp auth fullsight`; in Codex, run `codex mcp login fullsight` or sign in from the plugin's settings; in ChatGPT, sign in from the plugin's settings. Someone new can create their account and organization on the pages that open; the connection carries on once they have. Then try again.

## Steps

1. **See what's left.** Call `get_started`.
2. **Show it briefly.** List the steps that aren't done, the person's own first, then the organization's required ones, then optional ones. One line each. Mention any `problem` a step has.
3. **Offer what you can do here,** and do only what they agree to:
   - **Bring in their skills and MCP servers:** follow the `import-my-setup` skill.
   - **Set up what's theirs in this tool:** follow the `set-me-up` skill.
   - **Coding-agent usage on this laptop** (owners and admins): ask which agent to set up (Claude Code, Codex or Gemini CLI), call `get_coding_agent_setup` and show what would change in the file `this_laptop` names. With their OK, merge it in, keeping everything already there, with the key left as the placeholder. Then tell them to create an ingest key on the page in `key`, which shows it once, and paste it over the placeholder themselves. Never ask for the key in this conversation. Say that `everyone` covers deploying it to every laptop.
4. **Link the rest.** Steps marked `on_the_site` need keys or sign-ins that belong in Fullsight, not in a chat: connecting AI platforms, the company directory, seat prices, renewal dates, single sign-on, Slack and invitations. Give each one's `where` link.
5. **Finish** with what's done and what's next, in a line or two.

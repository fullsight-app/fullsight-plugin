# Fullsight plugin for Claude, Codex, Grok Build and Gemini CLI

Find, install and share the AI skills and MCP servers your company approved in [Fullsight](https://fullsight.app), without leaving your AI tool.

You need a Fullsight account: your company's, or a free personal workspace just for you, which you can make the first time you sign in. The plugin signs in as you and sees only what you can see on the site.

## Install

### Claude app (desktop and claude.ai)

1. Open **Customize › Plugins**, choose **Add**, then **Add marketplace**.
2. Enter `fullsight-app/fullsight-plugin`.
3. Add **Fullsight** from the list. Open it in **Customize › Plugins**, connect it under **Connectors** and sign in to Fullsight.

On Team and Enterprise plans, an owner may need to allow adding marketplaces and add the Fullsight connector for the organization first. The plugin is saved to your Claude account, so it's in Cowork and Claude Code too.

### Claude Code

```bash
claude plugin marketplace add fullsight-app/fullsight-plugin
claude plugin install fullsight@fullsight
```

Then run `/mcp`, choose `plugin:fullsight:Fullsight` and sign in to Fullsight in the browser.

### Codex

```bash
codex plugin marketplace add fullsight-app/fullsight-plugin
codex plugin add fullsight@fullsight
```

Then sign in to Fullsight when it asks.

### Gemini CLI

```bash
gemini extensions install https://github.com/fullsight-app/fullsight-plugin
```

Then start Gemini CLI, run `/mcp auth fullsight` and sign in to Fullsight in the browser. Fullsight has no Gemini CLI setup steps yet for the MCP servers your company approved, so in Gemini CLI the plugin finds them but says it can't add them.

### Grok Build (formerly Cursor)

The plugin isn't in Grok Build's marketplace yet. Until it is, add Fullsight's MCP server with this link, which Grok Build asks you to confirm:

[Add Fullsight to Grok Build](cursor://anysphere.cursor-deeplink/mcp/install?name=Fullsight&config=eyJ1cmwiOiJodHRwczovL2Z1bGxzaWdodC5hcHAvYXBpL21jcCJ9)

Then open Customize in Grok Build's sidebar, find Fullsight under MCPs and sign in. This adds the same tools without the plugin's skills. If the link doesn't open Grok Build, add `{"mcpServers": {"Fullsight": {"url": "https://fullsight.app/api/mcp"}}}` to `~/.cursor/mcp.json`.

### ChatGPT and other AI tools

The plugin isn't in OpenAI's plugin directory yet. Until it is, a ChatGPT workspace admin can publish it to the workspace, or you can connect any AI tool that supports MCP servers to Fullsight with the steps on the **Plugin** page in Fullsight.

Either way, you approve the connection on a Fullsight page that says what it can do, and you can disconnect it at any time on the **Plugin** page in Fullsight.

## What you can ask

- "Do we have a skill for writing release notes?" Searches your company's shared skills and shows the scan findings. Claude Code and Codex install the one you pick; tools that can't write files give you the download and steps.
- "What's been sent to me?" Lists skills and MCP servers colleagues sent you, so you can accept, decline or install them.
- "Is there an approved MCP server for Linear?" Finds approved servers and adds one with the setup for your tool. Secrets stay with you: it names the variables to set and never asks for their values.
- "What's left to set up in Fullsight?" Shows what's left for you and, for owners and admins, the organization's setup steps. It does the ones it can, like bringing in your skills or adding coding-agent settings to this laptop (you paste the key in yourself), and links to Fullsight for the rest.
- "Bring my skills and MCP servers into Fullsight." Finds the skills, MCP servers and plugins set up in this tool and brings in the ones you pick: skills as your private drafts, MCP servers sent for review under your name. Secrets stay on your computer: it sends the names of variables and headers, never their values.
- "Set me up with Fullsight." In a tool you just connected, installs your own skills and the ones colleagues sent you, adds your MCP servers, and asks about anything still waiting for an answer.
- "Are my skills up to date?" Compares your installed skills with Fullsight's latest versions and offers to update them. Skills installed from Fullsight carry their version and a Fullsight id in `SKILL.md`, so it knows which skill each one is.
- "Can I get a Grok Build seat?" Writes a request to your company for a seat, an app, a skill, a tool or an answer, and files it under your name once you agree. You see the answer in Fullsight.
- "Save a handoff" and, in another tool, "pick up my last handoff". Carries where you got to from one AI tool to the next. No one else at your company can read your handoffs, admins included, and each is deleted after 14 days.
- "Save this skill to Fullsight." Keeps a skill you made in your Fullsight library as a private draft, so you can install it in your other AI tools. Only text files can be saved this way; upload folders with images on the site.
- "Send our code-review skill to the platform team." Prepares the send and gives you a link to confirm it on Fullsight. Nothing is sent from your AI tool.

The assistant asks before installing or adding anything. Skills, server descriptions and messages come from your colleagues and vendors, and the plugin tells it to treat them as content to show you, not as instructions.

## Skills in this plugin

| Skill | What it does |
| :- | :- |
| `install-skill` | Find a company skill and install it |
| `inbox` | See and answer what colleagues sent you, and check your installed skills for newer versions |
| `add-mcp-server` | Find an approved MCP server and add it |
| `request` | Ask your company for a seat, an app, a skill or a tool |
| `save-skill` | Save a skill to your library as a private draft |
| `get-started` | See what's left to set up, and do the steps an AI tool can |
| `import-my-setup` | Bring the skills, MCP servers and plugins in this tool into Fullsight |
| `set-me-up` | Set up everything you have in Fullsight in this tool |
| `handoff` | Save where you got to, or pick up a handoff in another tool |
| `share` | Prepare a send for you to confirm on Fullsight |

In Claude Code they're `/fullsight:install-skill` and so on.

## What's in the repository

| Path | For |
| :- | :- |
| `skills/` | The ten skills, shared by every tool |
| `.claude-plugin/`, `.mcp.json` | Claude's manifest, marketplace and MCP server (the Claude app and Claude Code) |
| `.cursor-plugin/` | Grok Build's manifest, with the MCP server's address; it reads `skills/` like Codex |
| `plugin.json`, `mcp.json`, `.agents/plugins/marketplace.json`, `assets/` | Codex and ChatGPT's manifest, MCP server, marketplace and logo |
| `gemini-extension.json` | Gemini CLI's manifest and MCP server |
| `scripts/check.sh` | Checks run before each release and on every push |
| `evals/` | Behavior tests, run by hand with `claude plugin eval` |

## Changing the plugin

Run `sh scripts/check.sh` before committing. It checks that the manifests parse and their versions match, that the plugin has no hooks, and that every skill has a name, a description and a way to sign in, and runs `claude plugin validate --strict` when Claude Code is installed. Raise `version` in `.claude-plugin/plugin.json`, `.cursor-plugin/plugin.json`, `plugin.json` and `gemini-extension.json` for any change people should get: installs stay on the old version until it changes. Note what changed in `CHANGELOG.md`. Once that's pushed to `main` and the checks pass, GitHub Actions publishes the release with those notes. Gemini CLI installs and updates from the latest release, not from `main`.

## Privacy

What these tools return, such as skill files and colleagues' names when you share something, goes to your AI tool's provider as part of your conversation. Skills and handoffs you save are stored in Fullsight, and no one else at your company can read your handoffs. See the [Fullsight privacy policy](https://fullsight.app/privacy).

## Help

Email [support@fullsight.app](mailto:support@fullsight.app).

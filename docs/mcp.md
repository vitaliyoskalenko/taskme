---
sidebar_position: 0
title: Connect AI apps (MCP)
description: Let Claude, Claude Code, Codex, ChatGPT, Cursor, VS Code and other AI apps work with your TaskMe lists, tasks and notes.
---

# Connect AI apps (MCP)

TaskMe has an MCP server. With it, an AI app such as Claude, Claude Code, Codex, ChatGPT, Cursor or
VS Code can see and change your TaskMe lists, tasks, notes, comments, categories, tags and templates when you
ask it to. For example:

- "What's due today in TaskMe?"
- "Which movies did I watch last?"
- "Add 'Call the plumber' to my Home list for Friday at 9."
- "Mark the report task as done and comment that I sent it."

The server address is:

```
https://mcp.taskme.pro/mcp
```

You sign in to TaskMe and choose what the app may do. You can disconnect it at any time.

On Linux, TaskMe is a desktop app you can use together with your AI app:

[![Get it from the Snap Store](/img/snap-store-badge.svg)](https://snapcraft.io/taskme)

## Pick your app {#pick-your-app}

| App | How to connect |
|---|---|
| [Claude](#claude) (claude.ai, desktop, mobile) | Settings → Connectors → Add custom connector |
| [Claude Code](#claude-code) | `claude mcp add --transport http taskme https://mcp.taskme.pro/mcp` |
| [Codex](#codex) (CLI, IDE extension, app) | `codex mcp add taskme --url https://mcp.taskme.pro/mcp` |
| [ChatGPT](#chatgpt) | Settings → Apps & Connectors → Create |
| [Cursor](#cursor) | `mcp.json` with `"url"` |
| [VS Code](#vs-code) (Copilot) | `.vscode/mcp.json` with `"type": "http"` |
| [Windsurf](#windsurf) | `mcp_config.json` with `"serverUrl"` |
| [Gemini CLI](#gemini-cli) | `gemini mcp add --transport http taskme https://mcp.taskme.pro/mcp` |
| [Any other app](#other-apps) | The URL above, or an [API token](#with-an-api-token) |

Most apps sign in to TaskMe by themselves: you don't need to create an OAuth client or a token.
After you connect, the app appears in TaskMe under **Developer settings (API) → Connected apps**.

## What an AI app can do

| Reading | Changing |
|---|---|
| See your lists and who they are shared with | Create a list, also from a template; rename it, change its description, or delete one of your own |
| See the tasks of a list, with their subtasks, when each was created, and when and by whom it was completed | Create a task or a subtask |
| Find tasks due today, upcoming, overdue, starred, or assigned to you | Change a task's title, details, due date, reminder, priority, star or tags |
| Search tasks, comments and notes | Complete a task, or reopen it |
| See the comments of a task | Move a task to another list |
| See your notes | Delete a task |
| See your categories, tags and templates | Comment on a task |
| | Create, change or delete a note, and set its category and tags |
| | Create, rename, move or delete categories, and put a list into one |
| | Create, rename, recolor or delete your tags |
| | Create a template, rename it or delete one of your own |

An app can never change your email or password, delete your account, delete a list it doesn't own,
change who a list is shared with, or connect other apps.

## Claude

This works on claude.ai, in Claude Desktop and in the Claude mobile apps.

1. In Claude, open **Settings → Connectors** and choose **Add custom connector**.
2. Enter the name `TaskMe` and the URL `https://mcp.taskme.pro/mcp`, then choose **Add**.
3. Choose **Connect**. TaskMe opens. Sign in if it asks you to.
4. TaskMe shows what Claude asks for. To let it only read, check **Only let it see, not change**.
5. Choose **Allow**. You return to Claude, and TaskMe appears among your connectors.

In a chat, make sure TaskMe is turned on in the tools menu. Claude asks before it uses a tool that
changes or deletes something, unless you allowed that tool always.

On a Team or Enterprise plan, an owner of the organization may need to add the connector first.

## Claude Code

```sh
claude mcp add --transport http taskme https://mcp.taskme.pro/mcp
```

Then type `/mcp` in Claude Code, choose **taskme** and sign in to TaskMe in the browser that opens.

Add `--scope user` to have TaskMe in every project, not only in the current one.

## Codex

The Codex CLI, the Codex IDE extension and the Codex app share one setting, so you add TaskMe once:

```sh
codex mcp add taskme --url https://mcp.taskme.pro/mcp
codex mcp login taskme
```

The second command opens TaskMe in the browser. Sign in and choose **Allow**. Then `codex mcp list`
shows TaskMe, and in Codex you can type `/mcp` to see its tools.

You can also write it in `~/.codex/config.toml` yourself:

```toml
[mcp_servers.taskme]
url = "https://mcp.taskme.pro/mcp"
```

## ChatGPT

Custom MCP apps need a plan and a workspace that allow them, and the menu names change from time to time.

1. In ChatGPT, open **Settings → Apps & Connectors → Advanced settings** and turn on **Developer mode**.
2. Choose **Create**. Enter the name `TaskMe`, the URL `https://mcp.taskme.pro/mcp`, and choose
   **OAuth** for authentication.
3. Sign in to TaskMe when it opens, and choose **Allow**.

In a chat, choose TaskMe in the tools menu (**+ → More → Developer mode**).

## Cursor

Add the server to `~/.cursor/mcp.json`, or to `.cursor/mcp.json` in a project:

```json
{
  "mcpServers": {
    "taskme": {
      "url": "https://mcp.taskme.pro/mcp"
    }
  }
}
```

Cursor shows **Needs login** next to TaskMe in **Settings → MCP**. Choose it and sign in to TaskMe.

## VS Code

Add the server to `.vscode/mcp.json` in your project, or with **MCP: Add Server** in the command palette:

```json
{
  "servers": {
    "taskme": {
      "type": "http",
      "url": "https://mcp.taskme.pro/mcp"
    }
  }
}
```

VS Code asks you to sign in to TaskMe the first time Copilot uses it.

## Windsurf

Open **Windsurf Settings → Cascade → MCP servers → View raw config** (the file
`~/.codeium/windsurf/mcp_config.json`) and add:

```json
{
  "mcpServers": {
    "taskme": {
      "serverUrl": "https://mcp.taskme.pro/mcp"
    }
  }
}
```

Choose **Refresh**. Windsurf opens TaskMe to sign in the first time it uses it.

## Gemini CLI

```sh
gemini mcp add --transport http taskme https://mcp.taskme.pro/mcp
```

Then start `gemini`, type `/mcp auth taskme` and sign in to TaskMe in the browser.

Or add it to `~/.gemini/settings.json`:

```json
{
  "mcpServers": {
    "taskme": {
      "httpUrl": "https://mcp.taskme.pro/mcp"
    }
  }
}
```

## Other apps {#other-apps}

Any app that supports remote MCP servers over streamable HTTP with OAuth sign-in can connect with the
same URL. It finds the TaskMe sign-in by itself.

### With an API token {#with-an-api-token}

Use an API token for an app that can't sign in, but lets you add a header:

1. In TaskMe, open the main menu, then **Developer settings (API) → API tokens**, and create a token.
   Choose **Read only** if the app should not change anything.
2. Give the app this header:

```
Authorization: Bearer YOUR_API_TOKEN
```

For example, in Claude Code:

```sh
claude mcp add --transport http taskme https://mcp.taskme.pro/mcp --header "Authorization: Bearer YOUR_API_TOKEN"
```

In Codex, keep the token in an environment variable:

```sh
export TASKME_TOKEN=YOUR_API_TOKEN
codex mcp add taskme --url https://mcp.taskme.pro/mcp --bearer-token-env-var TASKME_TOKEN
```

Keep the token secret: anyone who has it can use your TaskMe account as the token allows.

## Disconnect an app

In TaskMe, open the main menu, then **Developer settings (API) → Connected apps**, and choose
**Disconnect** next to the app. It loses access at once. You can connect it again later.

For an API token, delete the token in **Developer settings (API) → API tokens**.

## If it doesn't work {#if-it-doesnt-work}

- **The app says it can't connect:** check that the URL is exactly `https://mcp.taskme.pro/mcp`,
  with `/mcp` at the end and no `/sse`.
- **The sign-in page doesn't open:** run the login again (`/mcp` in Claude Code, `codex mcp login taskme`
  in Codex, `/mcp auth taskme` in Gemini CLI). On a server without a browser, use an
  [API token](#with-an-api-token).
- **The app can read but not change anything:** you allowed only reading. Disconnect it in
  **Connected apps** and connect it again without **Only let it see, not change**.
- **It stopped working after a while:** it was disconnected in TaskMe, or its token was deleted.
  Sign in again from the app.

## Good to know

- **Dates and times** are kept in UTC. For "due today" the app can name your time zone, such as
  Europe/Kyiv: tell it where you are if it doesn't know. Without it, "today" is today's date in UTC, which
  may differ from yours near midnight.
- **Changes at the same time:** when someone changes another part of the same task, list or note while the
  app does, both changes are normally kept. When both change the same part, the app is told and can ask you.
- **Lists that need approval:** a task the app completes waits for an admin of the list to approve it,
  as when you complete it yourself.
- **Shared lists:** the app can do what you can do in the list, no more. Members see its changes as
  yours, and they are told about its comments.
- **Deleting is final.** Check before you let an app delete tasks or notes.
- **Privacy:** the MCP server keeps none of your data. What the app reads goes to the AI app you
  connected, under that app's privacy terms.

## For developers

- **Transport:** streamable HTTP at `https://mcp.taskme.pro/mcp`, stateless, JSON responses.
- **Authorization:** OAuth 2.1 with PKCE (S256), as in the MCP authorization specification.
  - Protected resource metadata (RFC 9728): `https://mcp.taskme.pro/.well-known/oauth-protected-resource/mcp`
  - Authorization server metadata (RFC 8414): `https://taskme.pro/.well-known/oauth-authorization-server`
  - Dynamic client registration (RFC 7591): `POST https://taskme.pro/oauth/register`. Apps without a
    secret register with `"token_endpoint_auth_method": "none"` and must use PKCE. Redirect URIs must be
    https, http on `localhost`, `127.0.0.1` or `[::1]` (any port), or, for apps without a secret, the
    app's own scheme.
  - Scopes: `read`, and `write`, which includes reading. Without a scope, the app asks for both.
  - The `resource` parameter (RFC 8707) is accepted for `https://mcp.taskme.pro/mcp`.
  - Access tokens last 30 minutes. Refresh tokens are used once each.
- **API tokens** from **Developer settings (API)** work as bearer tokens too.
- The server calls the [TaskMe API](/docs/category/taskme-api) with the caller's token, so the same
  rules apply as to the API.

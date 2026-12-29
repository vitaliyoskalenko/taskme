# TaskMe: to-do list and planner

**The planner for Linux you can run from Claude or ChatGPT.** Tasks, notes, routines and shared lists in one place, in
sync between your computer, phone and browser. Use the app, or ask your AI app to do it over MCP.

[![Get it from the Snap Store](static/img/snap-store-badge.svg)](https://snapcraft.io/taskme)

```sh
sudo snap install taskme
```

![TaskMe on Linux, next to questions you can ask an AI app](static/img/taskme-linux-ai.webp)

## Connect your AI app (MCP)

The server address is `https://mcp.taskme.pro/mcp`. For example, in Claude Code:

```sh
claude mcp add --transport http taskme https://mcp.taskme.pro/mcp
```

Then ask "What's due today in TaskMe?" or "Add 'Call the plumber' to my Home list for Friday at 9".
You choose whether an app may change your tasks or only read them, and you can disconnect it at any time.
[Steps for Claude, ChatGPT, Codex, Cursor, VS Code and others](https://docs.taskme.pro/docs/mcp)

![The AI apps page in TaskMe](static/img/taskme-ai-apps.webp)

## Get TaskMe

- Linux: [Snap Store](https://snapcraft.io/taskme) or a .deb from [taskme.pro](https://taskme.pro/#download)
- [Windows and macOS](https://taskme.pro/#download)
- [Android](https://play.google.com/store/apps/details?id=vision.osk.taskme.android) and [iPhone](https://apps.apple.com/app/id6747953359)
- [Web](https://app.taskme.pro)
- [JetBrains IDEs](https://plugins.jetbrains.com/plugin/26745-taskme), [Telegram bot](https://t.me/TaskMeSpaceBot) and
  [Discord bot](https://discord.com/oauth2/authorize?client_id=1417059858250727517)

TaskMe is free for personal use.

## Help

- [Documentation](https://docs.taskme.pro): AI apps, API and n8n
- [Report a problem or ask for a feature](https://github.com/vitaliyoskalenko/taskme/issues)

## About this repository

It holds the source of [docs.taskme.pro](https://docs.taskme.pro), made with [Docusaurus](https://docusaurus.io/), and the
issues of TaskMe. The app's own code is not here.

```sh
npm install
npm run start
```

After a change of `specs/taskme-openapi.yaml`, make the API pages again:

```sh
npm run docusaurus clean-api-docs taskme
npm run docusaurus gen-api-docs taskme
```

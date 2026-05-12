<div align="center">

# Lark Skills for Claude Code

**The most comprehensive Feishu/Lark integration suite for Claude Code**

17 production-grade skills covering the entire Feishu/Lark platform — messaging, documents, calendar, video conferencing, tasks, wiki, email, and more.

[English](#overview) | [中文](#概览)

</div>

---

## Overview

Turn Claude Code into your Feishu/Lark power tool. Manage messages, docs, sheets, calendar, tasks, email, video conferences, and more — all through natural language in your terminal.

### What's Included

| Category | Skill | What It Does |
|----------|-------|-------------|
| **Setup** | `lark-shared` | Auth, config, permissions — the foundation |
| **Messaging** | `lark-im` | Send/receive messages, manage group chats |
| **Documents** | `lark-doc` | Create, edit, search cloud documents |
| **Spreadsheets** | `lark-sheets` | Read/write cells, create tables, export data |
| **Database** | `lark-base` | Full多维表格 (Bitable) management — fields, records, views, forms, dashboards |
| **Calendar** | `lark-calendar` | View/create events, check availability, smart scheduling |
| **Email** | `lark-mail` | Compose, send, reply, forward, search emails |
| **Tasks** | `lark-task` | Create todos, track progress, assign to teammates |
| **Drive** | `lark-drive` | Upload/download files, manage folders and permissions |
| **Wiki** | `lark-wiki` | Browse and manage knowledge spaces |
| **Video Calls** | `lark-vc` | Query meeting records, get AI-generated summaries and transcripts |
| **Minutes** | `lark-minutes` | Access飞书妙记 — AI summaries, action items, chapters |
| **Whiteboard** | `lark-whiteboard` | Draw architecture diagrams, flowcharts, mind maps in Feishu |
| **Events** | `lark-event` | Real-time event subscription via WebSocket |
| **OpenAPI** | `lark-openapi-explorer` | Access any Feishu OpenAPI not covered by CLI |
| **Workflow** | `lark-workflow-meeting-summary` | Auto-generate meeting summary reports |
| **Workflow** | `lark-workflow-standup-report` | Daily standup: calendar + tasks digest |
| **Meta** | `lark-skill-maker` | Create your own custom Lark skills |

### Why This Pack?

- **Complete coverage** — 17 skills spanning every major Feishu/Lark API
- **Battle-tested** — Skills are actively maintained and used in production workflows
- **One dependency** — Only requires [lark-cli](https://open.feishu.cn/document/mcp_open_tools/feishu-cli-let-ai-actually-do-your-work-in-feishu)
- **Smart defaults** — Each skill knows when to activate and how to handle edge cases

---

## Quick Start

### Prerequisites

1. [Claude Code](https://docs.anthropic.com/en/docs/claude-code) installed
2. [lark-cli](https://open.feishu.cn/document/mcp_open_tools/feishu-cli-let-ai-actually-do-your-work-in-feishu) installed and configured
3. Node.js 18+

### Install All Skills

```bash
# Clone the repository
git clone https://github.com/Cookee24/lark-skills-pack.git

# Run the installer
cd lark-skills-pack
./install.sh
```

### Install Individual Skills

```bash
# Copy any skill to your Claude Code skills directory
cp -r lark-im ~/.claude/skills/
cp -r lark-doc ~/.claude/skills/
# ... etc
```

### Verify Installation

Open Claude Code and try:

```
> Check my today's calendar
> Create a new Feishu document with today's meeting notes
> Send a message to the #general group
```

---

## 概览

将 Claude Code 变成你的飞书/Lark 效率工具。通过终端自然语言管理消息、文档、表格、日历、任务、邮件、视频会议等。

### 安装

```bash
git clone https://github.com/Cookee24/lark-skills-pack.git
cd lark-skills-pack
./install.sh
```

安装后在 Claude Code 中直接使用：

```
> 查看我今天的日程
> 创建一个飞书文档，内容是今天的会议纪要
> 给 #general 群发一条消息
```

---

## Architecture

```
Claude Code
    │
    ├─ lark-shared (auth, config, permissions)
    │       │
    │       ├── lark-im ─────── Messaging
    │       ├── lark-doc ────── Documents
    │       ├── lark-sheets ─── Spreadsheets
    │       ├── lark-base ───── Bitable (多维表格)
    │       ├── lark-calendar ── Calendar & Scheduling
    │       ├── lark-mail ───── Email
    │       ├── lark-task ───── Tasks & Todos
    │       ├── lark-drive ──── File Management
    │       ├── lark-wiki ───── Knowledge Base
    │       ├── lark-vc ─────── Video Conferences
    │       ├── lark-minutes ── Minutes & Transcripts
    │       ├── lark-whiteboard ─ Whiteboard & Diagrams
    │       ├── lark-event ──── Real-time Events
    │       ├── lark-openapi ── Any OpenAPI Access
    │       ├── lark-workflow-* ─ Workflow Automation
    │       └── lark-skill-maker ─ Custom Skill Builder
    │
    └── lark-cli (command-line interface to Feishu/Lark APIs)
```

---

## License

MIT License — free to use, modify, and distribute.

---

## Contributing

Found a bug or want to add a skill? PRs welcome!

---

<div align="center">

**If this helps you, please star the repo ⭐**

Made with ❤️ for the Claude Code + Feishu community

</div>

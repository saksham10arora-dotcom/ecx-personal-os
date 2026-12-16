# ECX personal OS

The personal workflow [@nerfsaksham](https://github.com/saksham10arora-dotcom) runs on top of [ECX](https://github.com/saksham10arora-dotcom/everything-claude-codex): daily notes, a wiki, outreach, resume, content and money tracking, all as skills for Claude Code, Codex and other agents.

It works best with an ECX vault (the shared memory folder ECX sets up), but every skill is plain markdown, so read them, copy one, or rewrite them for your own life.

## Install

With the ECX app: say yes to **"Add Saksham's personal OS"** at the end of setup.

Without it:

```bash
git clone https://github.com/saksham10arora-dotcom/ecx-personal-os ~/.ecx-personal-os
~/.ecx-personal-os/install.sh
```

`./install.sh --uninstall` removes only the links it made.

## Skills

| Skill | What it does |
|---|---|
| `daily` | Morning briefing from your vault: priorities, deadlines, what changed |
| `weekly` | Weekly review across trackers |
| `standup` | What you did, what's next, what's blocked |
| `inbox` | Sort files dropped into the vault inbox |
| `wiki`, `wiki-health` | Compile notes into a linked wiki and check it for stale or orphan pages |
| `summary`, `tldr`, `project` | Vault summary, session summary, load one project's context |
| `video-notes` | Notes from a video (frames + transcript) |
| `opps`, `outreach`, `email`, `resume` | Opportunities pipeline, networking, email drafts, resume tracking |
| `content`, `brand`, `money` | Content queue, personal brand, income ideas |

The career skills are written for one person's situation (a student in India applying off campus). Treat them as examples to rewrite.

## Optional hooks and tools

- `hooks/ai_tell_guard.sh`: flags AI-writing tells (em dashes and friends) in files under your publish folders. Add it as a Claude Code `PostToolUse` hook on `Write|Edit`.
- `hooks/inbox_nudge.sh`: tells the agent at session start when the vault inbox has files to sort (`SessionStart`).
- `hooks/archive_now.sh`: archives the session buffer when a session stops (`Stop`).
- `tools/watch-notes/`: the video-notes helper (`pip install -r tools/watch-notes/requirements.txt`).
- `tools/vault-search/`: the older ChromaDB + LightRAG + CLIP search stack. ECX now recommends plain markdown, with qmd for search.
- `tools/jobs/tracker_staleness.py`: warns when tracker files go stale.

## License

MIT

# Install OS

Open the Terminal app (Command + Space, type Terminal, press Return), paste this line and press Return:

```
/bin/zsh -c "$(curl -fsSL https://raw.githubusercontent.com/JasonnLiangg/os-install/main/install.sh)"
```

It needs a GitHub account that has been invited. It is safe to paste again at any time: it skips what is done and
brings everything up to date.

## What you will be asked

1. **Your Mac password**, only if Homebrew is not installed yet. Nothing shows while you type; that is normal.
2. **A GitHub sign-in.** It may ask "Authenticate Git with your GitHub credentials?" (press Return), then shows a
   one-time code and says "Press Enter to open github.com in your browser" (press Return, paste the code, approve).
3. Nothing else until OS opens on its setup guide.

## What it does to this Mac

This page's script is short and public; it downloads the main installer from a private repository, so here is
everything that one does.

| It installs, only if missing | Where |
|---|---|
| Homebrew, git, the GitHub helper, Node.js, ffmpeg, yt-dlp, Python 3.12, jq | Homebrew's folders |
| Claude Code | Anthropic's own installer |
| Google Drive for desktop | Applications |
| The OS app | `~/OS`, `~/Applications/OS.app`, a shortcut on the Desktop |
| The engine's Python packages | `~/Library/Application Support/OS/venv` |
| Helper tools (captions, text reading, sound levels, clip search) | `~/.local/share/` |

| It adds | Where | If you already have something there |
|---|---|---|
| The ad-making skills | `~/.claude/skills` | Yours are kept. A skill of yours with the same name as one of these is left as it is, and named on screen |
| The workspace: copywriting rules, tools, brand, product and research files | `~/Desktop/TrueForm Workspace` | Your files are kept. The system's folders go in beside them; nothing of yours is replaced |
| Music, sound effects, pictures (about 750 MB) | `creative/`, `brand/` and `products/` in the workspace | A file of yours with the same name is kept |
| Two Claude Code hooks (a "Claude is working" light, a read-only guard on Shopify, Meta Ads and Drive) | `~/.claude/hooks`, `~/.claude/settings.json` | Your settings are kept; a copy of the file as it was is saved beside it |

It does not read or send your keys, does not touch your ad account, and spends nothing.

# Google Organizer — Claude Code Plugin

A Claude Code plugin that uses the [Google Workspace CLI](https://github.com/googleworkspace/cli)
to organize Gmail, Calendar and Drive through guided conversation.

Claude reads your Google data, shows you what it found, and acts **only on what you approve**.
Nothing is modified without your confirmation.

## Commands

| Command | What it does |
|---|---|
| `/gorg-status` | Dashboard: unread mail, upcoming events, recent files |
| `/gorg-inbox` | Gmail: group by sender, create labels, archive newsletters |
| `/gorg-calendar` | Calendar: find conflicts and overloaded days |
| `/gorg-drive` | Drive: loose files, likely duplicates, folder structure |

## Installation

### Prerequisites

- [Node.js](https://nodejs.org) >= 18
- [Claude Code](https://claude.ai/code) (`npm install -g @anthropic-ai/claude-code`)

### 1. Clone the repository

```bash
git clone https://github.com/caioplcerda/Google-Workspace-Organizer
cd Google-Workspace-Organizer
```

### 2. Run the setup

```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

The script will:
- Install the `gws` CLI (`@googleworkspace/cli`)
- Install `jq` (recommended, via Homebrew on macOS)
- Open OAuth authentication with your Google account

### 3. Open in Claude Code

```bash
claude .
```

The `/gorg-*` commands become available automatically.

## How it works

1. You run a command such as `/gorg-inbox`
2. Claude fetches your data through the `gws` CLI
3. It analyses the patterns and shows you a summary
4. It proposes specific actions
5. It executes **only** what you approve

Every command follows the same shape: check auth → collect → analyse → propose → execute on
approval. Archiving is preferred over deleting throughout, because archiving is reversible.

## OAuth permissions

During `gws auth setup` you will authorize:

- **Gmail** — read messages, create labels, archive
- **Calendar** — read and edit events
- **Drive** — read and organize files

These are broad, read-write scopes. The plugin's own safety rule is that Claude never acts
without your explicit approval, but the token itself can do anything the scopes allow — so
treat it like any other credential.

## Authenticating on another machine

If one machine is already authenticated, you can move the credentials:

```bash
# On the authenticated machine
gws auth export > credentials.json

# On the new machine
export GOOGLE_WORKSPACE_CLI_TOKEN=$(cat credentials.json)
```

`credentials.json` is a live credential for your entire Google account. Never commit it, never
paste it into a chat or an issue, and delete it once the new machine is set up. It is covered
by `.gitignore` here, but that only protects this repository.

## Project structure

```
Google-Workspace-Organizer/
├── .claude/
│   └── commands/           # Claude Code slash commands
│       ├── gorg-status.md
│       ├── gorg-inbox.md
│       ├── gorg-calendar.md
│       └── gorg-drive.md
├── scripts/
│   └── setup.sh            # Automated setup
├── CLAUDE.md               # Context and rules for Claude
└── README.md
```

## Contributing

Pull requests welcome. To add a new flow:

1. Create `.claude/commands/gorg-<name>.md`
2. Follow the existing pattern: check auth → collect → analyse → propose → execute on approval
3. Document it in the README

## Licence

MIT — see [LICENSE](LICENSE).

# Kal - Personal AI Assistant

**Kal** is your personal AI assistant for server management, automation, and task execution. Built on OpenClaw, it lives on your VPS and does literally everything for you.

## 🚀 Quick Start

### One-Command Install

```bash
curl -fsSL https://raw.githubusercontent.com/RSuyash/kal/main/scripts/install.sh | sudo bash
```

### Manual Install

```bash
# Clone the repo
git clone https://github.com/RSuyash/kal.git /opt/kal
cd /opt/kal

# Run setup
sudo bash scripts/setup.sh

# Check status
systemctl status kal
```

## 📁 Structure

```
kal/
├── docker-compose.yml    # Container orchestration
├── Dockerfile           # Build instructions
├── .env.example         # Config template
├── scripts/
│   ├── install.sh       # One-click install
│   └── setup.sh         # Manual setup
├── systemd/
│   └── kal.service      # Systemd service file
├── skills/              # Custom automation skills
└── workspace/           # Agent memory & context
```

## 🔧 Configuration

Copy `.env.example` to `.env` and fill in your credentials:

```bash
cp .env.example .env
nano .env  # Edit with your tokens
```

### Required Variables

| Variable | Description |
|----------|-------------|
| `TELEGRAM_BOT_TOKEN` | Your Telegram bot token from @BotFather |
| `OPENCLAW_GATEWAY_TOKEN` | Secure token for gateway auth |
| `CLAUDE_AI_SESSION_KEY` | Your Claude session key |

## 📱 Usage

### Telegram Commands

Message your bot on Telegram:
- `"Check server status"`
- `"Restart docker containers"`
- `"Deploy the latest changes"`
- `"Show me the logs"`

### CLI Access

```bash
# View logs
journalctl -u kal -f

# Check status
systemctl status kal

# Restart assistant
sudo systemctl restart kal
```

## 🛠️ Skills

Skills are automation scripts your assistant can run:

- **Server Management** - SSH, Docker, system commands
- **Deployment** - Git operations, builds, releases
- **Monitoring** - Health checks, alerts, metrics
- **Custom** - Add your own in `skills/`

## 📊 System Requirements

- Ubuntu 22.04+ or Debian 11+
- Docker & Docker Compose
- 2GB RAM minimum
- 10GB disk space

## 🔒 Security

- Runs as isolated `kal` user
- Systemd service with restart policies
- No root access inside containers
- Encrypted Telegram communication

## 📝 License

MIT License - See LICENSE file

## 🙏 Credits

Built on [OpenClaw](https://github.com/openclaw/openclaw)

---

**Made with ❤️ by Suyash**

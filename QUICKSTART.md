# Quickstart Guide

Get Kal running in 5 minutes!

## Prerequisites

- Ubuntu 22.04+ or Debian 11+
- Docker & Docker Compose installed
- Root access to your VPS
- Telegram account (for bot interface)

---

## Option 1: One-Click Install (Recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/RSuyash/kal/main/scripts/install.sh | sudo bash
```

Then:
1. Edit `/opt/kal/.env` with your credentials
2. `sudo systemctl start kal`
3. `sudo systemctl status kal`

---

## Option 2: Manual Install

### Step 1: Clone the repo

```bash
sudo git clone https://github.com/RSuyash/kal.git /opt/kal
cd /opt/kal
```

### Step 2: Run setup

```bash
sudo bash scripts/setup.sh
```

### Step 3: Configure

```bash
sudo nano /opt/kal/.env
```

Fill in:
- `TELEGRAM_BOT_TOKEN` - From @BotFather
- `OPENCLAW_GATEWAY_TOKEN` - Any secure random string
- `CLAUDE_AI_SESSION_KEY` - Your Claude session

### Step 4: Start

```bash
sudo systemctl start kal
sudo systemctl enable kal  # Auto-start on boot
```

---

## Get Your Telegram Bot Token

1. Open Telegram and search for `@BotFather`
2. Send `/newbot`
3. Follow prompts to name your bot
4. Copy the token (looks like: `123456789:ABCdefGHIjklMNOpqrsTUVwxyz`)
5. Add to `.env` as `TELEGRAM_BOT_TOKEN`

---

## Verify Installation

```bash
# Check service status
sudo systemctl status kal

# View logs
sudo journalctl -u kal -f

# Check containers
sudo docker ps
```

---

## Test Your Assistant

Message your bot on Telegram:

```
Check server status
```

It should respond with a health report!

---

## Common Commands

| Command | Description |
|---------|-------------|
| `sudo systemctl start kal` | Start Kal |
| `sudo systemctl stop kal` | Stop Kal |
| `sudo systemctl restart kal` | Restart Kal |
| `sudo systemctl status kal` | Check status |
| `journalctl -u kal -f` | View live logs |
| `docker-compose -C /opt/kal logs` | View container logs |

---

## Troubleshooting

### Kal won't start

```bash
# Check logs
sudo journalctl -u kal --no-pager -n 50

# Check .env file
sudo cat /opt/kal/.env

# Test docker-compose
cd /opt/kal && sudo -u kal docker-compose config
```

### Telegram bot not responding

1. Verify `TELEGRAM_BOT_TOKEN` is correct
2. Check bot is not blocked
3. Restart: `sudo systemctl restart kal`

### Permission errors

```bash
sudo chown -R kal:kal /opt/kal
```

---

## Next Steps

1. **Add custom skills** - See `skills/README.md`
2. **Configure SSH access** - Add your SSH key to `config/.ssh/`
3. **Set up monitoring** - Add health check skills
4. **Customize responses** - Edit agent personality in config

---

**Need help?** Check the main README.md or open an issue on GitHub.

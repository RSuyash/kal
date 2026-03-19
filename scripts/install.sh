#!/bin/bash
#
# Kal - One Click Install Script
# Installs Kal Personal Assistant on your VPS
#
# Usage: curl -fsSL https://raw.githubusercontent.com/RSuyash/kal/main/scripts/install.sh | sudo bash
#

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Check if running as root
if [[ $EUID -ne 0 ]]; then
    log_error "This script must be run as root"
    exit 1
fi

log_info "Installing Kal Personal Assistant..."

# Create kal user
log_info "Creating kal user..."
useradd -r -m -s /bin/bash kal 2>/dev/null || log_info "User kal already exists"

# Create directories
log_info "Creating directories..."
mkdir -p /opt/kal/{config,workspace,.ssh}

# Clone repository
if [[ -d /opt/kal/.git ]]; then
    log_info "Updating existing installation..."
    cd /opt/kal && git pull
else
    log_info "Cloning repository..."
    git clone https://github.com/RSuyash/kal.git /opt/kal
fi

# Fix ownership
chown -R kal:kal /opt/kal

# Create .env if not exists
if [[ ! -f /opt/kal/.env ]]; then
    log_info "Creating .env file..."
    cp /opt/kal/.env.example /opt/kal/.env
    log_yellow "⚠️  Edit /opt/kal/.env with your credentials!"
fi

# Create systemd service
log_info "Creating systemd service..."
cat > /etc/systemd/system/kal.service << 'EOF'
[Unit]
Description=Kal Personal Assistant
After=network.target docker.service
Requires=docker.service

[Service]
Type=oneshot
RemainAfterExit=yes
WorkingDirectory=/opt/kal
User=kal
Group=kal
ExecStart=/usr/bin/docker-compose up -d
ExecStop=/usr/bin/docker-compose down --remove-orphans
Restart=on-failure
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

# Reload systemd
systemctl daemon-reload
systemctl enable kal

log_success "Kal installed successfully!"
echo ""
echo "========================================"
echo "  Next Steps:"
echo "========================================"
echo ""
echo "1. Edit configuration:"
echo "   nano /opt/kal/.env"
echo ""
echo "2. Add your Telegram bot token and Claude credentials"
echo ""
echo "3. Start Kal:"
echo "   sudo systemctl start kal"
echo ""
echo "4. Check status:"
echo "   sudo systemctl status kal"
echo ""
echo "5. View logs:"
echo "   journalctl -u kal -f"
echo ""
echo "========================================"

#!/bin/bash
#
# Kal - Manual Setup Script
# Run this if you cloned the repo manually
#
# Usage: sudo bash scripts/setup.sh
#

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
log_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

if [[ $EUID -ne 0 ]]; then
    log_error "This script must be run as root"
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KAL_DIR="$(dirname "$SCRIPT_DIR")"

log_info "Setting up Kal in ${KAL_DIR}..."

# Create kal user
log_info "Creating kal user..."
useradd -r -m -s /bin/bash kal 2>/dev/null || log_info "User kal already exists"

# Create directories
log_info "Creating directories..."
mkdir -p ${KAL_DIR}/{config,workspace,.ssh}

# Fix ownership
log_info "Fixing ownership..."
chown -R kal:kal ${KAL_DIR}

# Create .env if not exists
if [[ ! -f ${KAL_DIR}/.env ]]; then
    log_info "Creating .env file..."
    cp ${KAL_DIR}/.env.example ${KAL_DIR}/.env
    log_warning "Edit ${KAL_DIR}/.env with your credentials!"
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

# Update working directory in service
sed -i "s|WorkingDirectory=/opt/kal|WorkingDirectory=${KAL_DIR}|g" /etc/systemd/system/kal.service

# Reload systemd
systemctl daemon-reload
systemctl enable kal

log_success "Kal setup complete!"
echo ""
log_info "To start Kal:"
echo "  sudo systemctl start kal"
echo ""
log_info "To check status:"
echo "  sudo systemctl status kal"
echo ""
log_info "To view logs:"
echo "  journalctl -u kal -f"

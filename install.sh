#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Configure binary cache for Coder workspaces
mkdir -p ~/.config/nix
cat > ~/.config/nix/nix.conf << 'EOF'
experimental-features = nix-command flakes
substituters = https://cache.nixos.org https://nix.elliottmgmt.com
trusted-substituters = https://nix.elliottmgmt.com
# If your cache has a signing key, uncomment and add it:
# trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= nix.elliottmgmt.com:<YOUR-PUBLIC-KEY>
EOF

# Activate home-manager configuration
# Uses nix run to bootstrap home-manager on first run
nix run home-manager/master -- switch --flake "${SCRIPT_DIR}#coder"

#!/bin/bash
set -e

# Source utility functions
source /usr/local/bin/setup-functions.sh

echo "Starting setup process..."

echo "Setup completed successfully!"

# ===== START PROCESS MANAGEMENT =====
echo "Starting process management with supervisord..."
exec /usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf

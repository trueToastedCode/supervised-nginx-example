#!/bin/bash
set -e

# Source utility functions
source /usr/local/bin/setup-functions.sh

# Wenn Argumente übergeben werden, führe diese aus statt standard workflow
if [ $# -gt 0 ]; then
    exec "$@"
fi

echo "Starting setup process..."

echo "Setup completed successfully!"

# ===== START PROCESS MANAGEMENT =====
echo "Starting process management with supervisord..."
exec /usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf

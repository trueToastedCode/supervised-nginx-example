FROM nginx:alpine

# Install supervisord, bash, and tini
RUN apk add --no-cache bash supervisor tini

# Create supervisor directories
RUN mkdir -p /etc/supervisor/conf.d /var/log/supervisor

# Copy configurations
COPY default.conf /etc/nginx/conf.d/default.conf
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Copy scripts
COPY background.sh /usr/local/bin/background.sh
COPY watcher.sh /usr/local/bin/watcher.sh
COPY entrypoint.sh /entrypoint.sh
COPY setup-functions.sh /usr/local/bin/setup-functions.sh

# Make script executable
RUN chmod +x /usr/local/bin/background.sh /usr/local/bin/watcher.sh /usr/local/bin/setup-functions.sh /entrypoint.sh

# Expose ports
EXPOSE 80

# Use tini as PID 1 for proper init behavior
ENTRYPOINT ["/sbin/tini", "--", "/entrypoint.sh"]

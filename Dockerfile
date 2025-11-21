# n8n with FFmpeg for Render.com
# Base image: Official n8n Docker image
FROM docker.n8n.io/n8nio/n8n:latest

# Switch to root user to install system packages
USER root

# Install FFmpeg and dependencies
# Using Alpine Linux package manager (apk)
RUN apk add --no-cache \
    ffmpeg \
    && rm -rf /var/cache/apk/*

# Verify FFmpeg installation
RUN ffmpeg -version && echo "✅ FFmpeg installed successfully!"

# Switch back to node user for security best practices
USER node

# Expose n8n default port
EXPOSE 5678

# Start command is inherited from base n8n image
# Default: n8n start

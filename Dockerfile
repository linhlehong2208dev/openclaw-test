FROM node:20-slim

USER root

# Cài Chromium và dependencies
RUN apt-get update && \
    apt-get install -y \
    chromium \
    fonts-liberation \
    libasound2 \
    libatk-bridge2.0-0 \
    libatk1.0-0 \
    libcups2 \
    libdbus-1-3 \
    libgbm1 \
    libgtk-3-0 \
    libnspr4 \
    libnss3 \
    libxcomposite1 \
    libxdamage1 \
    libxfixes3 \
    libxrandr2 \
    xdg-utils \
    wget \
    ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Cài n8n global (với quyền root)
RUN npm install -g n8n

# Tạo user node
RUN if ! id -u node > /dev/null 2>&1; then \
      useradd -m -u 1000 -s /bin/bash node; \
    fi

# Chuyển sang user node
USER node

# Cài Puppeteer
WORKDIR /home/node/custom-modules
RUN npm init -y && \
    npm install puppeteer puppeteer-extra puppeteer-extra-plugin-stealth

# Set environment
ENV NODE_PATH=/home/node/custom-modules/node_modules \
    PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium \
    PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true \
    N8N_USER_FOLDER=/home/node/.n8n

WORKDIR /home/node

EXPOSE 5678

CMD ["n8n"]
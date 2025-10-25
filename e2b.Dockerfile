# E2B Template: UI Agent Sandbox
FROM e2bdev/base:latest

# Set working directory
WORKDIR /home/user

# Add build-time cache busting arguments
ARG CACHEBUST=1

# Clone game template repository at root (with cache busting)
RUN git clone https://github.com/ludiz-games/ui-agent-sandbox.git . && git pull origin main

# Install dependencies
RUN yarn install

# Copy startup script
COPY startup.sh /home/user/startup.sh
RUN chmod +x /home/user/startup.sh

# Expose ports
EXPOSE 5173

# Set user and environment
RUN useradd -m -s /bin/bash user && chown -R user:user /home/user
USER user

# Run startup script on container start
CMD ["/home/user/startup.sh"]
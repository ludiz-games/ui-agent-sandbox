#!/bin/bash
# Startup script for UI Agent Sandbox

echo "🚀 Setting up UI Agent Sandbox..."

# Make sure we're in the right directory
cd /home/user

echo "📦 Installing dependencies..."

# Install dependencies
yarn install || echo "No package.json found"

echo "✅ Template setup complete!"
echo "Repository: ui-agent-sandbox"

echo ""
echo "🎮 Ready to start development!"
echo "Ports available: 5173"

# Keep container running
tail -f /dev/null
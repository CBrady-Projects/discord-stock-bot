#!/bin/bash
# Quick Start Script for Discord Stock Bot

echo "🤖 Discord Stock Bot - Quick Start"
echo "===================================="
echo ""

# Check if .env exists
if [ ! -f .env ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
    echo "⚠️  IMPORTANT: Edit .env and add your Discord bot token!"
    echo "   Run: nano .env"
    echo ""
    echo "Get your token from: https://discord.com/developers/applications"
    echo ""
    exit 1
fi

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed!"
    echo "Install Docker from: https://docs.docker.com/get-docker/"
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed!"
    echo "Install Docker Compose from: https://docs.docker.com/compose/install/"
    exit 1
fi

# Check if DISCORD_TOKEN is set in .env
if grep -q "your_discord_bot_token_here" .env; then
    echo "⚠️  WARNING: You haven't set your Discord token yet!"
    echo "   Edit .env and replace 'your_discord_bot_token_here' with your actual token"
    echo ""
    read -p "Do you want to continue anyway? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo "🚀 Starting Discord Stock Bot..."
echo ""

# Build and start
docker-compose up -d --build

echo ""
echo "✅ Bot is starting up!"
echo ""
echo "📊 Available commands in Discord:"
echo "   !chart AAPL 1d     - Show stock chart"
echo "   !heatmap tech      - Show tech sector heatmap"
echo "   !options AAPL      - Show options data"
echo "   !quote TSLA        - Quick stock quote"
echo "   !market            - Show market indices"
echo "   !help_finance      - Show all commands"
echo ""
echo "📋 Useful commands:"
echo "   View logs:    docker-compose logs -f"
echo "   Stop bot:     docker-compose down"
echo "   Restart bot:  docker-compose restart"
echo ""

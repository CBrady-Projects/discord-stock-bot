# 🚀 Discord Stock Bot

Discord bot that posts stock, crypto, and futures charts with candlesticks, volume, moving averages, VWAP, and volume profile overlays — plus quick price checks and options-flow commands.

## Features
- **Stock Charts** — Monthly, weekly, daily, hourly, and minute candles (NYSE, NASDAQ, OTC)
- **Crypto Charts** — BTC, ETH, SOL, XRP, DOGE, and 30+ more
- **Futures Charts** — ES, NQ, YM, CL, GC, VIX, and more
- **Price Checks** — Quick price with pre-market/after-hours data
- **Overlays** — SMA 20/50/200, VWAP with bands, Volume Profile (POC, Value Area)
- **Options Flow** — `!10bagger`, `!JOINIS` (high-probability call plays sourced from Unusual Whales flow)

## Prerequisites
- [Docker](https://docs.docker.com/get-docker/) and [Docker Compose](https://docs.docker.com/compose/install/)
- A Discord bot token ([create one here](https://discord.com/developers/applications))
- Alpaca API keys ([sign up free here](https://alpaca.markets/))

## Quick Start

### 1. Clone the repo
```bash
git clone https://github.com/CBrady-Projects/discord-stock-bot.git
cd discord-stock-bot
```

### 2. Create your .env file
```bash
cp env.example .env
```

### 3. Edit .env with your keys
```bash
nano .env
```
Fill in:
- `DISCORD_TOKEN` — Your Discord bot token
- `APCA_API_KEY_ID` — Your Alpaca API key
- `APCA_API_SECRET_KEY` — Your Alpaca secret key

### 4. Build and run
```bash
docker-compose up -d
```
Or use the included quick-start script, which checks prerequisites for you:
```bash
./start.sh
```

### 5. Check logs
```bash
docker-compose logs -f
```
You should see: `BotName has connected to Discord!`

## Commands

| Command | Description |
|---------|-------------|
| `!help` | Show all commands |
| `!cd AAPL` | Daily stock chart |
| `!cw TSLA` | Weekly stock chart |
| `!ch NVDA` | Hourly stock chart |
| `!c5m SPY` | 5-minute stock chart |
| `!ccd BTC` | Daily crypto chart |
| `!fd ES` | Daily futures chart |
| `!p AAPL` | Quick price check |
| `!10bagger` | High-risk/high-reward option trade pick |
| `!JOINIS` | Top 3 high-probability calls (Unusual Whales flow) |

## Management

```bash
# Stop the bot
docker-compose down

# Rebuild after code changes
docker-compose up -d --build

# View logs
docker-compose logs -f

# Restart
docker-compose restart
```

## Discord Bot Setup Reminder
Make sure your bot has these enabled in the [Discord Developer Portal](https://discord.com/developers/applications):
1. **Bot** → Privileged Gateway Intents → **Message Content Intent** ✅
2. Invite the bot to your server with the `bot` scope and `Send Messages` + `Attach Files` permissions

## Data Sources
- **Stocks**: Alpaca (primary) → Yahoo Finance (fallback)
- **Crypto**: Yahoo Finance
- **Futures**: Yahoo Finance

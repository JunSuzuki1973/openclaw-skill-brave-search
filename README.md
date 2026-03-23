# Brave Search Skill for OpenClaw

Web search skill for OpenClaw supporting **Brave Search** and **Tavily** as configurable providers.

## About

This skill enables OpenClaw agents to perform web searches using either the Brave Search API or the Tavily Search API. It provides fast search results with support for region filtering, language selection, news search, and freshness filters. The active provider is selected via the `SEARCH_PROVIDER` environment variable.

## Features

- 🔍 **Web Search** - Fast, privacy-focused search results
- 🌍 **Region-Specific** - Filter results by country (JP, US, GB, DE, etc.)
- 🌐 **Localized Results** - Language-specific search (ja, en, de, fr, es)
- 📰 **News Search** - Recent news articles
- 🖼️ **Image Search** - Image results (Brave only)
- 🎥 **Video Search** - Video results (Brave only)
- 📅 **Freshness Filters** - Search by time period (past day/week/month/year)
- 🔄 **Dual Provider** - Switch between Brave Search and Tavily at runtime

## Installation

1. Copy this skill directory to your OpenClaw workspace:
   ```bash
   cp -r brave-search ~/.openclaw/workspace/skills/
   ```

2. Configure your search provider(s):

### Brave Search Setup

Create the API configuration file:
```bash
mkdir -p ~/.clawdbot
cat > ~/.clawdbot/brave-search-config.json << 'EOF'
{
  "apiKey": "your_brave_search_api_key_here"
}
EOF
```

Replace `your_brave_search_api_key_here` with your actual Brave Search API key.

### Tavily Setup

Set the Tavily API key via environment variable (recommended):
```bash
export TAVILY_API_KEY="tvly-your_tavily_api_key_here"
```

Or create a config file:
```bash
cat > ~/.clawdbot/tavily-config.json << 'EOF'
{
  "apiKey": "tvly-your_tavily_api_key_here"
}
EOF
```

Get your Tavily API key at https://app.tavily.com (1,000 free API credits/month).

### Provider Selection

Set `SEARCH_PROVIDER` to choose the active provider (defaults to `brave`):
```bash
export SEARCH_PROVIDER=tavily  # or brave (default)
```

## Usage

The skill provides Bash helper scripts for common operations:

### Basic Search
```bash
~/.openclaw/workspace/skills/brave-search/scripts/search.sh "your query"
```

### Japanese Search
```bash
~/.openclaw/workspace/skills/brave-search/scripts/search_ja.sh "検索クエリ"
```

### News Search
```bash
~/.openclaw/workspace/skills/brave-search/scripts/search_news.sh "your query"
```

## API Examples

### Basic Web Search
```bash
curl -X GET 'https://api.search.brave.com/res/v1/web/search?q=AI%20agents&count=10' \
  -H 'X-Subscription-Token: {apiKey}' \
  | jq '.web.results[] | {title, url}'
```

### Japanese Results with Country Filter
```bash
curl -X GET 'https://api.search.brave.com/res/v1/web/search?q=AIエージェント&country=JP&search_lang=ja&ui_lang=ja' \
  -H 'X-Subscription-Token: {apiKey}' \
  | jq '.web.results[]'
```

### Recent News (Past Week)
```bash
curl -X GET 'https://api.search.brave.com/res/v1/web/search?q=OpenAI&freshness=pw&result_filter=news' \
  -H 'X-Subscription-Token: {apiKey}' \
  | jq '.web.results[]'
```

### Date Range Filter
```bash
curl -X GET 'https://api.search.brave.com/res/v1/web/search?q=AI%20research&freshness=2025-01-01to2025-12-31' \
  -H 'X-Subscription-Token: {apiKey}' \
  | jq '.web.results[]'
```

## Configuration

### Brave Search
API credentials are stored in `~/.clawdbot/brave-search-config.json`:
```json
{
  "apiKey": "your_api_key_here"
}
```

### Tavily
API key via environment variable or `~/.clawdbot/tavily-config.json`:
```bash
export TAVILY_API_KEY="tvly-your_api_key_here"
```
```json
{
  "apiKey": "tvly-your_api_key_here"
}
```

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `SEARCH_PROVIDER` | Active search provider (`brave` or `tavily`) | `brave` |
| `TAVILY_API_KEY` | Tavily API key (alternative to config file) | — |

## Query Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `q` | string | Search query string |
| `count` | integer | Number of results (1-20, default: 20) |
| `offset` | integer | Pagination offset (default: 0) |
| `country` | string | 2-letter country code (e.g., JP, US, GB, DE) |
| `search_lang` | string | ISO language code for results (e.g., ja, en, de) |
| `ui_lang` | string | ISO language code for UI elements |
| `safesearch` | string | strict, moderate, or off (default: moderate) |
| `freshness` | string | pd, pw, pm, py (past day/week/month/year) or date range |
| `result_filter` | string | Filter results (web, news, images, videos) |

## Country Codes

Common country codes:
- `JP` - Japan
- `US` - United States
- `GB` - United Kingdom
- `DE` - Germany
- `FR` - France
- `ALL` - All countries (default)

## Language Codes

Common language codes:
- `ja` - Japanese
- `en` - English
- `de` - German
- `fr` - French
- `es` - Spanish

## Freshness Values

- `pd` - Past day (past 24 hours)
- `pw` - Past week
- `pm` - Past month
- `py` - Past year
- `YYYY-MM-DDtoYYYY-MM-DD` - Date range

## Requirements

- OpenClaw workspace
- Brave Search API key and/or Tavily API key
- `curl` and `jq` for scripts

## Rate Limits

### Brave Search
- Free tier: 2,000 requests per month
- Check your subscription for current limits

### Tavily
- Free tier: 1,000 API credits per month
- Check https://app.tavily.com for current limits

## License

MIT

## Author

Created for OpenClaw by Jun Suzuki

---

For more information about Brave Search API, visit: https://api.search.brave.com

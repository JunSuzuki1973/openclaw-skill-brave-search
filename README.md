# Brave Search Skill for OpenClaw

Brave Search API skill for OpenClaw - Privacy-focused web search with region-specific and localized results.

## About

This skill enables OpenClaw agents to perform web searches using the Brave Search API. It provides fast, privacy-focused search results with support for region filtering, language selection, and various search types (web, news, images, videos).

## Features

- 🔍 **Web Search** - Fast, privacy-focused search results
- 🌍 **Region-Specific** - Filter results by country (JP, US, GB, DE, etc.)
- 🌐 **Localized Results** - Language-specific search (ja, en, de, fr, es)
- 📰 **News Search** - Recent news articles
- 🖼️ **Image Search** - Image results
- 🎥 **Video Search** - Video results
- 📅 **Freshness Filters** - Search by time period (past day/week/month/year)

## Installation

1. Copy this skill directory to your OpenClaw workspace:
   ```bash
   cp -r brave-search ~/.openclaw/workspace/skills/
   ```

2. Create the API configuration file:
   ```bash
   mkdir -p ~/.clawdbot
   cat > ~/.clawdbot/brave-search-config.json << 'EOF'
   {
     "apiKey": "your_brave_search_api_key_here"
   }
   EOF
   ```

3. Replace `your_brave_search_api_key_here` with your actual Brave Search API key.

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

API credentials are stored in `~/.clawdbot/brave-search-config.json`:

```json
{
  "apiKey": "your_api_key_here"
}
```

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
- Brave Search API key
- `curl` and `jq` for scripts

## Rate Limits

- Free tier: 2,000 requests per month
- Check your subscription for current limits

## License

MIT

## Author

Created for OpenClaw by Jun Suzuki

---

For more information about Brave Search API, visit: https://api.search.brave.com

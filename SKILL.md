---
name: brave-search
description: Web search skill supporting Brave Search and Tavily providers with region-specific and localized results.
---

# Web Search Skill (Brave + Tavily)

This skill provides web search via two configurable providers: **Brave Search** (default) and **Tavily**.

## Provider Selection

Set the `SEARCH_PROVIDER` environment variable to choose a provider:

- `brave` (default) — Uses Brave Search API
- `tavily` — Uses Tavily Search API

```bash
export SEARCH_PROVIDER=tavily  # or brave (default)
```

## Configuration

### Brave Search

API credentials are stored in `~/.clawdbot/brave-search-config.json`:
```json
{
  "apiKey": "your_brave_search_api_key_here"
}
```

### Tavily

Tavily credentials can be provided via environment variable or config file:

**Option 1: Environment variable (recommended)**
```bash
export TAVILY_API_KEY="tvly-your_tavily_api_key_here"
```

**Option 2: Config file** (`~/.clawdbot/tavily-config.json`):
```json
{
  "apiKey": "tvly-your_tavily_api_key_here"
}
```

Get your Tavily API key at https://app.tavily.com (1,000 free API credits/month).

## API Endpoint

**Base URL:** `https://api.search.brave.com/res/v1/web/search`

### Search Query

```bash
curl -X GET 'https://api.search.brave.com/res/v1/web/search?q={query}' \
  -H 'Accept: application/json' \
  -H 'Accept-Encoding: gzip' \
  -H 'X-Subscription-Token: {apiKey}'
```

## Query Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `q` | string | Yes | Search query string |
| `count` | integer | No | Number of results (1-20, default: 20) |
| `offset` | integer | No | Pagination offset (default: 0) |
| `country` | string | No | 2-letter country code (e.g., JP, US, GB, DE) |
| `search_lang` | string | No | ISO language code for search results (e.g., ja, en, de) |
| `ui_lang` | string | No | ISO language code for UI elements |
| `safesearch` | string | No | strict, moderate, or off (default: moderate) |
| `freshness` | string | No | pd, pw, pm, py (past day/week/month/year) or date range |
| `text_decorations` | boolean | No | Enable bolding of query terms (default: true) |
| `spellcheck` | boolean | No | Enable spellcheck (default: true) |
| `result_filter` | string | No | Filter results (web, news, images, videos) |
| `units` | string | No | Distance units (km, mi) |

## Response Format

```json
{
  "web": {
    "results": [
      {
        "title": "Page Title",
        "url": "https://example.com",
        "description": "Page description...",
        "published": "2025-12-30T00:00:00+00:00",
        "author": ["Author Name"],
        "type": "web"
      }
    ]
  },
  "query": {
    "original": "search query",
    "cleaned": "search query"
  },
  "results_count": 1000000
}
```

## Usage Examples

### Basic Search
```bash
curl -X GET 'https://api.search.brave.com/res/v1/search?q=AI%20agents' \
  -H 'X-Subscription-Token: {apiKey}' \
  | jq '.web.results[] | {title, url}'
```

### Japanese Results with Country Filter
```bash
curl -X GET 'https://api.search.brave.com/res/v1/search?q=AIエージェント&country=JP&search_lang=ja&ui_lang=ja' \
  -H 'X-Subscription-Token: {apiKey}' \
  | jq '.web.results[]'
```

### Recent News (Past Week)
```bash
curl -X GET 'https://api.search.brave.com/res/v1/search?q=OpenAI&freshness=pw&result_filter=news' \
  -H 'X-Subscription-Token: {apiKey}' \
  | jq '.web.results[]'
```

### Limited Results
```bash
curl -X GET 'https://api.search.brave.com/res/v1/search?q=Python%20programming&count=5' \
  -H 'X-Subscription-Token: {apiKey}' \
  | jq '.web.results[:3]'
```

### Date Range Filter
```bash
curl -X GET 'https://api.search.brave.com/res/v1/search?q=AI%20research&freshness=2025-01-01to2025-12-31' \
  -H 'X-Subscription-Token: {apiKey}' \
  | jq '.web.results[]'
```

## Helper Scripts

### Quick Search
```bash
#!/bin/bash
# ~/.openclaw/workspace/skills/brave-search/scripts/search.sh

API_KEY=$(cat ~/.clawdbot/brave-search-config.json | jq -r '.apiKey')
QUERY="$1"

curl -s -X GET "https://api.search.brave.com/res/v1/search?q=$(printf '%s' "$QUERY" | jq -sRr @uri)" \
  -H "X-Subscription-Token: $API_KEY" \
  | jq '.web.results[] | {title, url}'
```

### Japanese Search
```bash
#!/bin/bash
# ~/.openclaw/workspace/skills/brave-search/scripts/search_ja.sh

API_KEY=$(cat ~/.clawdbot/brave-search-config.json | jq -r '.apiKey')
QUERY="$1"

curl -s -X GET "https://api.search.brave.com/res/v1/search?q=$(printf '%s' "$QUERY" | jq -sRr @uri)&country=JP&search_lang=ja&ui_lang=ja" \
  -H "X-Subscription-Token: $API_KEY" \
  | jq '.web.results[]'
```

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

## Result Filters

- `web` - Web results (default)
- `news` - News articles
- `images` - Image search
- `videos` - Video search

## Tavily API

### Endpoint

**Base URL:** `https://api.tavily.com/search` (POST)

### Tavily Query Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `api_key` | string | Yes | Tavily API key |
| `query` | string | Yes | Search query string (max 400 chars) |
| `max_results` | integer | No | Number of results (default: 10) |
| `search_depth` | string | No | "basic" or "advanced" (default: basic) |
| `topic` | string | No | "general", "news", or "finance" |
| `time_range` | string | No | "day", "week", "month", "year" |
| `include_domains` | array | No | Restrict results to specific domains |
| `exclude_domains` | array | No | Exclude specific domains |

### Tavily Response Format

```json
{
  "results": [
    {
      "title": "Page Title",
      "url": "https://example.com",
      "content": "Page content snippet...",
      "score": 0.95
    }
  ],
  "query": "search query"
}
```

### Tavily Usage Examples

#### Basic Search
```bash
curl -s -X POST 'https://api.tavily.com/search' \
  -H 'Content-Type: application/json' \
  -d '{"api_key": "{apiKey}", "query": "AI agents", "max_results": 10}' \
  | jq '.results[] | {title, url}'
```

#### News Search (Past Week)
```bash
curl -s -X POST 'https://api.tavily.com/search' \
  -H 'Content-Type: application/json' \
  -d '{"api_key": "{apiKey}", "query": "OpenAI", "topic": "news", "time_range": "week", "max_results": 10}' \
  | jq '.results[]'
```

#### Japanese Search (Best-Effort Locale)
```bash
curl -s -X POST 'https://api.tavily.com/search' \
  -H 'Content-Type: application/json' \
  -d '{"api_key": "{apiKey}", "query": "AIエージェント (日本語 Japan)", "country": "japan", "max_results": 10}' \
  | jq '.results[]'
```

## Rate Limits

### Brave Search
- Free tier: 2,000 requests per month
- Check subscription for current limits

### Tavily
- Free tier: 1,000 API credits per month
- Check https://app.tavily.com for current limits

## Notes

- Always include `X-Subscription-Token` header with API key (Brave)
- Tavily uses POST requests with JSON body; Brave uses GET with query parameters
- URL-encode query parameters (Brave)
- Use `jq` for JSON parsing
- Set `SEARCH_PROVIDER=tavily` to switch to Tavily; default is Brave
- Tavily supports a `country` parameter for locale targeting (e.g., `"country": "japan"`); Japanese queries also prepend locale context for additional relevance

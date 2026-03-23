#!/bin/bash
# News search (past week) - supports Brave Search and Tavily providers

SEARCH_PROVIDER="${SEARCH_PROVIDER:-brave}"
QUERY="${1:-AI}"

if [ "$SEARCH_PROVIDER" = "tavily" ]; then
  # Tavily Search - use topic=news and time_range=week
  if [ -n "$TAVILY_API_KEY" ]; then
    API_KEY="$TAVILY_API_KEY"
  else
    API_KEY=$(cat ~/.clawdbot/tavily-config.json 2>/dev/null | jq -r '.apiKey')
  fi

  if [ -z "$API_KEY" ] || [ "$API_KEY" = "null" ]; then
    echo "Error: TAVILY_API_KEY not set and ~/.clawdbot/tavily-config.json not found" >&2
    exit 1
  fi

  curl -s -X POST "https://api.tavily.com/search" \
    -H "Content-Type: application/json" \
    -d "$(jq -n --arg q "$QUERY" --arg key "$API_KEY" '{
      api_key: $key,
      query: $q,
      max_results: 10,
      search_depth: "basic",
      topic: "news",
      time_range: "week"
    }')" \
    | jq '.results[]'
else
  # Brave Search (default)
  API_KEY=$(cat ~/.clawdbot/brave-search-config.json | jq -r '.apiKey')

  curl -s -X GET "https://api.search.brave.com/res/v1/search?q=$(printf '%s' "$QUERY" | jq -sRr @uri)&freshness=pw&result_filter=news&count=10" \
    -H "X-Subscription-Token: $API_KEY" \
    | jq '.web.results[]'
fi

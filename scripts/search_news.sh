#!/bin/bash
# Brave Search - News search (past week)

API_KEY=$(cat ~/.clawdbot/brave-search-config.json | jq -r '.apiKey')
QUERY="${1:-AI}"

curl -s -X GET "https://api.search.brave.com/res/v1/search?q=$(printf '%s' "$QUERY" | jq -sRr @uri)&freshness=pw&result_filter=news&count=10" \
  -H "X-Subscription-Token: $API_KEY" \
  | jq '.web.results[]'

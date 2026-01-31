#!/bin/bash
# Brave Search - Japanese web search

API_KEY=$(cat ~/.clawdbot/brave-search-config.json | jq -r '.apiKey')
QUERY="${1:-AI}"

curl -s -X GET "https://api.search.brave.com/res/v1/search?q=$(printf '%s' "$QUERY" | jq -sRr @uri)&country=JP&search_lang=ja&ui_lang=ja&count=10" \
  -H "X-Subscription-Token: $API_KEY" \
  | jq '.web.results[]'

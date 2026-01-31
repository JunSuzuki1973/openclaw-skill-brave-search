#!/bin/bash
# Brave Search - Basic web search

API_KEY=$(cat ~/.clawdbot/brave-search-config.json | jq -r '.apiKey')
QUERY="${1:-OpenClaw}"

curl -s -X GET "https://api.search.brave.com/res/v1/search?q=$(printf '%s' "$QUERY" | jq -sRr @uri)&count=10" \
  -H "X-Subscription-Token: $API_KEY" \
  | jq '.web.results[] | {title, url}'

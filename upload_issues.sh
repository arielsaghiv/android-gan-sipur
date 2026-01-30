#!/bin/bash
TOKEN="YOUR_GITHUB_TOKEN_HERE"
REPO="arielsaghiv/android-gan-sipur"
JSON_FILE="github-issues.json"

echo "Creating GitHub issues from $JSON_FILE..."
echo "Repository: $REPO"
echo ""

# Read total count
TOTAL=$(jq '.issues | length' $JSON_FILE)
echo "Total issues to create: $TOTAL"
echo ""

COUNT=0
CREATED=0
FAILED=0

# Read each issue and create
jq -c '.issues[]' $JSON_FILE | while read issue; do
  COUNT=$((COUNT + 1))
  
  # Extract fields
  TITLE=$(echo "$issue" | jq -r '.title')
  BODY=$(echo "$issue" | jq -r '.body')
  LABELS=$(echo "$issue" | jq -r '.labels | join(",")')
  
  echo "[$COUNT/$TOTAL] Creating: $TITLE"
  
  # Create labels array for API
  LABELS_JSON=$(echo "$issue" | jq -c '.labels')
  
  # Create issue via API
  RESPONSE=$(curl -s -X POST \
    -H "Authorization: token $TOKEN" \
    -H "Accept: application/vnd.github.v3+json" \
    "https://api.github.com/repos/$REPO/issues" \
    -d "{\"title\": $(echo "$TITLE" | jq -R -s .), \"body\": $(echo "$BODY" | jq -R -s .), \"labels\": $LABELS_JSON}")
  
  # Check if successful
  if echo "$RESPONSE" | jq -e '.number' > /dev/null 2>&1; then
    ISSUE_NUM=$(echo "$RESPONSE" | jq -r '.number')
    echo "  ✓ Created issue #$ISSUE_NUM"
    CREATED=$((CREATED + 1))
  else
    echo "  ✗ Failed: $(echo "$RESPONSE" | jq -r '.message // "Unknown error"')"
    FAILED=$((FAILED + 1))
  fi
  
  # Rate limit: wait 2 seconds between requests
  sleep 2
done

echo ""
echo "================================================"
echo "Summary:"
echo "  Total: $TOTAL"
echo "  Created: $CREATED"
echo "  Failed: $FAILED"
echo "================================================"

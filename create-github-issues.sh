#!/bin/bash
set -euo pipefail

# GitHub Issue Creation Script
# Reads consolidated issues from github-issues.json and creates them using GitHub CLI

REPO="arielsaghiv/android-gan-sipur"
JSON_FILE="github-issues.json"
LOG_FILE="github-issues-$(date +%Y%m%d-%H%M%S).log"

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Counters
TOTAL=0
SUCCESS=0
FAILED=0

echo -e "${BLUE}================================================${NC}"
echo -e "${BLUE}  GitHub Issues Creation Script${NC}"
echo -e "${BLUE}================================================${NC}"
echo ""
echo -e "Repository: ${YELLOW}$REPO${NC}"
echo -e "Source File: ${YELLOW}$JSON_FILE${NC}"
echo -e "Log File: ${YELLOW}$LOG_FILE${NC}"
echo ""

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    echo -e "${RED}ERROR: GitHub CLI (gh) is not installed${NC}"
    echo "Install it from: https://cli.github.com/"
    exit 1
fi

# Check if authenticated
if ! gh auth status &> /dev/null; then
    echo -e "${RED}ERROR: Not authenticated with GitHub CLI${NC}"
    echo "Run: gh auth login"
    exit 1
fi

# Check if JSON file exists
if [ ! -f "$JSON_FILE" ]; then
    echo -e "${RED}ERROR: $JSON_FILE not found${NC}"
    exit 1
fi

# Check if jq is installed
if ! command -v jq &> /dev/null; then
    echo -e "${RED}ERROR: jq is not installed${NC}"
    echo "Install it: sudo apt-get install jq (Ubuntu/Debian) or brew install jq (macOS)"
    exit 1
fi

# Validate JSON structure
if ! jq empty "$JSON_FILE" 2>/dev/null; then
    echo -e "${RED}ERROR: Invalid JSON format in $JSON_FILE${NC}"
    exit 1
fi

# Count total issues
TOTAL=$(jq -r '.issues | length' "$JSON_FILE")
echo -e "${GREEN}Found $TOTAL issues to create${NC}"
echo ""

# Confirm before proceeding
read -p "Do you want to proceed with creating $TOTAL issues? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Aborted by user${NC}"
    exit 0
fi

echo ""
echo -e "${BLUE}Starting issue creation...${NC}"
echo ""

# Initialize log file
echo "GitHub Issues Creation Log - $(date)" > "$LOG_FILE"
echo "Repository: $REPO" >> "$LOG_FILE"
echo "Total Issues: $TOTAL" >> "$LOG_FILE"
echo "========================================" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

# Read and create issues
ISSUE_NUM=0
jq -c '.issues[]' "$JSON_FILE" | while read -r issue; do
    ISSUE_NUM=$((ISSUE_NUM + 1))
    
    # Extract issue details
    title=$(echo "$issue" | jq -r '.title')
    body=$(echo "$issue" | jq -r '.body')
    labels=$(echo "$issue" | jq -r '.labels | join(",")')
    
    # Display progress
    echo -e "${BLUE}[$ISSUE_NUM/$TOTAL]${NC} Creating: ${YELLOW}$title${NC}"
    
    # Log to file
    echo "[$ISSUE_NUM/$TOTAL] $title" >> "$LOG_FILE"
    echo "Labels: $labels" >> "$LOG_FILE"
    
    # Create the issue
    if gh issue create \
        --repo "$REPO" \
        --title "$title" \
        --body "$body" \
        --label "$labels" 2>&1 | tee -a "$LOG_FILE"; then
        
        echo -e "  ${GREEN}✅ Success${NC}"
        echo "  Status: SUCCESS" >> "$LOG_FILE"
        SUCCESS=$((SUCCESS + 1))
    else
        echo -e "  ${RED}❌ Failed${NC}"
        echo "  Status: FAILED" >> "$LOG_FILE"
        FAILED=$((FAILED + 1))
    fi
    
    echo "" >> "$LOG_FILE"
    echo ""
    
    # Rate limit protection - GitHub API allows ~30 requests per minute
    # Sleep for 2 seconds between requests to be safe
    if [ $ISSUE_NUM -lt $TOTAL ]; then
        sleep 2
    fi
done

# Wait for background process to complete
wait

# Final summary
echo ""
echo -e "${BLUE}================================================${NC}"
echo -e "${BLUE}  Summary${NC}"
echo -e "${BLUE}================================================${NC}"
echo -e "Total Issues: ${YELLOW}$TOTAL${NC}"
echo -e "Successful: ${GREEN}$SUCCESS${NC}"
echo -e "Failed: ${RED}$FAILED${NC}"
echo ""
echo -e "Full log saved to: ${YELLOW}$LOG_FILE${NC}"
echo ""

if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}✅ All issues created successfully!${NC}"
    exit 0
else
    echo -e "${YELLOW}⚠️  Some issues failed. Check the log file for details.${NC}"
    exit 1
fi

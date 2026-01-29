#!/bin/bash

# GitHub Issues Creation Script for Gan Sipur v1.0
# This script automates the creation of GitHub issues, milestones, and labels
# Requires: GitHub CLI (gh) and jq

set -e

REPO="arielsaghiv/android-gan-sipur"
ISSUES_JSON="/tmp/github_issues.json"

echo "======================================"
echo "GitHub Issues Creation for Gan Sipur"
echo "======================================"
echo ""

# Check if GitHub CLI is installed
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI (gh) is not installed."
    echo "Please install it first:"
    echo "  macOS: brew install gh"
    echo "  Ubuntu/Debian: sudo apt install gh"
    echo "  Or visit: https://cli.github.com/"
    exit 1
fi

# Check if jq is installed
if ! command -v jq &> /dev/null; then
    echo "❌ jq is not installed."
    echo "Please install it first:"
    echo "  macOS: brew install jq"
    echo "  Ubuntu/Debian: sudo apt install jq"
    exit 1
fi

# Check if issues JSON exists
if [ ! -f "$ISSUES_JSON" ]; then
    echo "❌ Issues JSON file not found at: $ISSUES_JSON"
    echo "Please generate it first using the Python script."
    exit 1
fi

# Check authentication
echo "Checking GitHub authentication..."
if ! gh auth status &> /dev/null; then
    echo "❌ Not authenticated with GitHub."
    echo "Please run: gh auth login"
    exit 1
fi

echo "✅ GitHub CLI authenticated"
echo ""

# Create milestones
echo "Creating milestones..."
echo ""

create_milestone() {
    local title=$1
    local description=$2
    
    # Check if milestone already exists
    if gh api repos/$REPO/milestones --jq ".[] | select(.title==\"$title\") | .title" | grep -q "$title"; then
        echo "⏭️  Milestone '$title' already exists"
    else
        gh api repos/$REPO/milestones \
            -f title="$title" \
            -f description="$description" \
            -f state="open" > /dev/null
        echo "✅ Created milestone: $title"
    fi
}

create_milestone "v1.0" "Initial Release with core features and mock data"
create_milestone "v1.1" "API Integration & Enhancements"
create_milestone "v2.0" "Advanced Features"

echo ""
echo "Creating labels..."
echo ""

create_label() {
    local name=$1
    local color=$2
    local description=$3
    
    # Check if label already exists
    if gh label list --repo $REPO --json name --jq ".[] | select(.name==\"$name\") | .name" | grep -q "$name"; then
        echo "⏭️  Label '$name' already exists"
    else
        gh label create "$name" \
            --repo $REPO \
            --color "$color" \
            --description "$description" 2>/dev/null || echo "⚠️  Could not create label: $name"
        echo "✅ Created label: $name"
    fi
}

# Priority labels
create_label "P0-Critical" "D73A4A" "Must-have for release"
create_label "P1-High" "FF9800" "Important for good UX"
create_label "P2-Medium" "FFC107" "Nice to have"
create_label "P3-Low" "4CAF50" "Can be deferred"

# Type labels
create_label "feature" "0366D6" "New feature implementation"
create_label "enhancement" "A2EEEF" "Improvement to existing feature"
create_label "testing" "9C27B0" "Test automation and QA"
create_label "documentation" "808080" "Documentation updates"

echo ""
echo "Creating issues..."
echo ""

# Get milestone numbers
v10_milestone=$(gh api repos/$REPO/milestones --jq '.[] | select(.title=="v1.0") | .number')

# Counter for created issues
created_count=0
skipped_count=0

# Read and create each issue
cat $ISSUES_JSON | jq -c '.[]' | while read issue; do
    title=$(echo $issue | jq -r '.title')
    body=$(echo $issue | jq -r '.body')
    labels=$(echo $issue | jq -r '.labels | join(",")')
    milestone=$(echo $issue | jq -r '.milestone')
    
    # Map milestone name to number
    milestone_number=""
    if [ "$milestone" == "v1.0" ]; then
        milestone_number=$v10_milestone
    fi
    
    # Check if issue already exists
    existing=$(gh issue list --repo $REPO --search "in:title $title" --json title --jq '.[0].title' 2>/dev/null || echo "")
    
    if [ "$existing" == "$title" ]; then
        echo "⏭️  Issue already exists: $title"
        skipped_count=$((skipped_count + 1))
    else
        # Create the issue
        if [ -n "$milestone_number" ]; then
            gh issue create \
                --repo $REPO \
                --title "$title" \
                --body "$body" \
                --label "$labels" \
                --milestone "$milestone_number" > /dev/null
        else
            gh issue create \
                --repo $REPO \
                --title "$title" \
                --body "$body" \
                --label "$labels" > /dev/null
        fi
        
        echo "✅ Created issue: $title"
        created_count=$((created_count + 1))
        
        # Rate limiting: sleep briefly between requests
        sleep 1
    fi
done

echo ""
echo "======================================"
echo "✅ GitHub Issues Creation Complete!"
echo "======================================"
echo ""
echo "Summary:"
echo "  - Created: $created_count issues"
echo "  - Skipped: $skipped_count issues (already exist)"
echo ""
echo "View issues at: https://github.com/$REPO/issues"
echo ""

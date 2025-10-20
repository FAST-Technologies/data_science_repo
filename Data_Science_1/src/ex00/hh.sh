#!/bin/sh

output="hh.json"

if [ $# -eq 0 ]; then
    echo "Usage: $0 <vacancy_name>"
    echo "Example: $0 \"data scientist\""
    exit 1
fi

vacancy_name="$1"
encoded_name=$(printf '%s\n' "$vacancy_name" | sed 's/ /%20/g')
api_url="https://api.hh.ru/vacancies?text=${encoded_name}&per_page=20"

curl -s "$api_url" | jq '.' > "$output"

if [ $? -eq 0 ] && [ -s "$output" ]; then
    echo "Successfully downloaded vacancy information to $output"
    found_count=$(jq -r '.found // "unknown"' $output 2>/dev/null)
    items_count=$(jq -r '.items | length // 0' $output 2>/dev/null)
    echo "Found $found_count total vacancies matching \"$vacancy_name\""
    echo "Retrieved $items_count vacancies in this request"
else
    echo "Error: Failed to download vacancy information"
    exit 1
fi
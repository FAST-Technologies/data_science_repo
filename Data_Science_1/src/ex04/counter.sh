#!/bin/sh

input="../ex03/hh_positions.csv"
script_name="../ex03/cleaner.sh"
output="hh_uniq_positions.csv"

if [ ! -f "$input" ]; then
    echo "Error: $input file not found. Please run $script_name first."
    exit 1
fi

echo '"name","count"' > "$output"

tail -n +2 "$input" | \
    awk -F',' '{print $3}' | \
    sed 's/^"//; s/"$//' | \
    sort | \
    uniq -c | \
    sort -nr | \
    awk '{printf "\"%s\",%d\n", $2, $1}' >> "$output"

if [ $? -eq 0 ]; then
    echo "Successfully counted unique positions: $output"
    echo "Total unique position types: $(tail -n +2 $output | wc -l)"
    echo "Results preview:"
    head -n 4 $output
else
    echo "Error: Failed to count unique positions"
    exit 1
fi
#!/bin/sh

input="../ex01/hh.csv"
script_name="../ex01/json_to_csv.sh"
output="hh_sorted.csv"

if [ ! -f "$input" ]; then
    echo "Error: $input file not found. Please run $script_name first."
    exit 1
fi

head -n 1 "$input" > "$output"

# Use -t',' to specify comma as field separator
# Use -k2,2 for created_at column and -k1,1n for id column (numeric sort)
tail -n +2 "$input" | sort -t',' -k2,2 -k1,1n >> "$output"

if [ $? -eq 0 ]; then
    echo "Successfully sorted CSV file: $output"
    echo "Total records (including header): $(wc -l < $output)"
    echo "Header preserved: $(head -n 1 $output)"
else
    echo "Error: Failed to sort CSV file"
    exit 1
fi
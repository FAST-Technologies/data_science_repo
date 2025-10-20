#!/bin/sh

input="../ex00/hh.json"
jq_input="filter.jq"
script_name="../ex00/hh.sh"
output="hh.csv"

if [ ! -f "$input" ]; then
    echo "Error: $input file not found. Please run $script_name first."
    exit 1
fi

if [ ! -f "$jq_input" ]; then
    echo "Error: $jq_input file not found."
    exit 1
fi

jq -r -f $jq_input $input > $output

if [ $? -eq 0 ]; then
    echo "Successfully converted JSON to CSV: $output"
    echo "Number of records (including header): $(wc -l < $output)"
else
    echo "Error: Failed to convert JSON to CSV"
    exit 1
fi
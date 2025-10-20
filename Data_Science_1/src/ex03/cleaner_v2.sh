#!/bin/sh

input="../ex02/hh_sorted.csv"
output="hh_positions.csv"

if [ ! -f "$input" ]; then
    echo "Error: $input file not found. Please run ../ex02/sorter.sh first."
    exit 1
fi

head -n 1 "$input" > "$output"

tail -n +2 "$input" | while IFS= read -r line; do
    echo "$line" | awk 'BEGIN {
        FPAT = "([^, ]*)|(\"[^\"]+\")"
        OFS = ","
    } {
        name = gensub(/^"/, "", 1, $3)
        name = gensub(/"$/, "", 1, name)
        levels = ""
        if (tolower(name) ~ /junior/) levels = (levels ? levels "/" : "") "Junior"
        if (tolower(name) ~ /middle/) levels = (levels ? levels "/" : "") "Middle"
        if (tolower(name) ~ /senior/) levels = (levels ? levels "/" : "") "Senior"
        new_name = levels ? levels : "-"
        $3 = "\"" new_name "\""
        print $0
    }' >> "$output"
done

if [ $? -eq 0 ]; then
    echo "Successfully cleaned position names: $output"
    echo "Total records (including header): $(wc -l < "$output")"
    echo "Sample of cleaned data:"
    head -n 4 "$output"
else
    echo "Error: Failed to clean position names"
    exit 1
fi
#!/bin/sh

input="../ex03/hh_positions.csv"
script_name="partitioner.sh"

# (format: YYYY-MM-DD.csv)
partition_files=$(ls -1 *.csv 2>/dev/null | grep -E '^[0-9]{4}-[0-9]{2}-[0-9]{2}\.csv$' | sort)

if [ -z "$partition_files" ]; then
    echo "Error: No date partition files found. Please run $script_name first."
    echo "Looking for files with pattern: YYYY-MM-DD.csv"
    exit 1
fi

echo "Found partition files:"
echo "$partition_files"
echo ""

output_file="concatenated_positions.csv"

header_written=0

for file in $partition_files; do
    echo "Processing: $file"
    
    if [ $header_written -eq 0 ]; then
        cat "$file" > "$output_file"
        header_written=1
        echo "  Added header and $(tail -n +2 "$file" | wc -l) data records"
    else
        tail -n +2 "$file" >> "$output_file"
        echo "  Added $(tail -n +2 "$file" | wc -l) data records"
    fi
done

echo ""
echo "Concatenation completed successfully!"
echo "Output file: $output_file"
echo "Total records (including header): $(wc -l < "$output_file")"

if [ -f "$input" ]; then
    original_count=$(wc -l < "$input")
    concatenated_count=$(wc -l < "$output_file")
    
    if [ "$original_count" -eq "$concatenated_count" ]; then
        echo "✓ Record count matches original file ($original_count lines)"
    else
        echo "⚠ Warning: Record count mismatch!"
        echo "  Original: $original_count lines"
        echo "  Concatenated: $concatenated_count lines"
    fi
fi
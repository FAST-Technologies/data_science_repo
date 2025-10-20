#!/bin/sh

input="../ex03/hh_positions.csv"
script_name="../ex03/cleaner.sh"
output="hh_uniq_positions.csv"

if [ ! -f "$input" ]; then
    echo "Error: $input file not found. Please run $script_name first."
    exit 1
fi

header=$(head -n 1 "$input")

temp_data="temp_data.csv"
tail -n +2 "$input" > "$temp_data"

# Extract date part (YYYY-MM-DD)
dates=$(awk -F',' '{print $2}' "$temp_data" | sed 's/^"//; s/"$//' | sed 's/T.*//' | sort -u)

echo "Found the following unique dates:"
echo "$dates"
echo ""

for date in $dates; do
    output_file="${date}.csv"
    echo "$header" > "$output_file"
    awk -F',' -v target_date="$date" '
        {
            created_at = $2
            gsub(/^"/, "", created_at)
            gsub(/"$/, "", created_at)
            gsub(/T.*/, "", created_at)
            
            if (created_at == target_date) {
                print $0
            }
        }
    ' "$temp_data" >> "$output_file"
    
    record_count=$(tail -n +2 "$output_file" | wc -l)
    echo "Created partition: $output_file with $record_count records"
done

rm -f "$temp_data"

echo ""
echo "Partitioning completed successfully!"
echo "Created partition files:"
ls -1 *.csv | grep -E '^[0-9]{4}-[0-9]{2}-[0-9]{2}\.csv$' | sort
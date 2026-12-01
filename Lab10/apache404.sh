
#!/bin/bash

# Apache log analysis
# Laboratory work 10

LOG="${1:-apache.log}"

if [ ! -f "$LOG" ]; then
    echo "Log file not found: $LOG"
    exit 1
fi

# Match HTTP status code 404
PATTERN='^[^]]*\] "[^"]*" 404([[:space:]]|$)'

# Save all matching records
grep -E "$PATTERN" "$LOG" > errors404.txt

# Count errors
COUNT=$(wc -l < errors404.txt)

echo "HTTP 404 error records:"
cat errors404.txt

echo
echo "Total 404 errors: $COUNT"


#!/usr/bin/env bash
# Laboratory work 10
# Group: KI-406
# Variant: 4

set -euo pipefail
cd "$(dirname "$0")"
source ./config.env

ROOT="$SURNAME"

# 9. Create directories (variant 4)
mkdir -p "$ROOT/BBB"
mkdir -p "$ROOT/CCC/GR1"
mkdir -p "$ROOT/DDD/GR2"

# Create files
printf '%s\n' "$EMAIL" > "$ROOT/CCC/GR1/${FIRSTNAME}.txt"
printf '%s\n%s\n' "$GROUP" "$DATE" > "$ROOT/DDD/GR2/${SURNAME}.txt"

# 10. Copy files
cp "$ROOT/CCC/GR1/${FIRSTNAME}.txt" "$ROOT/"
cp "$ROOT/DDD/GR2/${SURNAME}.txt" "$ROOT/"

echo "Directory structure:"
find "$ROOT" | sort

# 11. Validate email
if grep -Eq '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' "$ROOT/${FIRSTNAME}.txt"; then
    echo "Email is valid."
else
    echo "Email is invalid."
    exit 1
fi

# 13. Apache HTTP 404 errors
if [ ! -f "$LOGFILE" ]; then
    echo "Log file not found: $LOGFILE"
    exit 1
fi

grep -E 'HTTP/[0-9.]+" 404 ' "$LOGFILE" > errors404.txt || test "$?" -eq 1

cat errors404.txt

COUNT=$(wc -l < errors404.txt)
echo "Кількість 404: $COUNT"


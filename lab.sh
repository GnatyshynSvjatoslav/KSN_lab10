
#!/usr/bin/env bash
# Laboratory work 10
# Group: KI-406
# Variant: 4

set -euo pipefail
cd "$(dirname "$0")"
source ./config.env

ROOT="$SURNAME"

# 9. Create directories and files

mkdir -p "$ROOT/BBB"
mkdir -p "$ROOT/CCC/GR1"
mkdir -p "$ROOT/DDD/GR2"

printf '%s\n' "$EMAIL" > "$ROOT/CCC/GR1/${NAME}.txt"

printf 'Group: %s\nDate: %s\n' "$GROUP" "$(date +%d.%m.%Y)" > "$ROOT/DDD/GR2/${SURNAME}.txt"

# 10. Copy files

cp "$ROOT/CCC/GR1/${NAME}.txt" "$ROOT/"
cp "$ROOT/DDD/GR2/${SURNAME}.txt" "$ROOT/"

echo "Directory structure:"
find "$ROOT" | sort

# 11. Email validation

if grep -Eq '^[[:alnum:]._%+-]+@[[:alnum:]-]+(\.[[:alnum:]-]+)+$' "$ROOT/${NAME}.txt"; then
    echo "Email is valid."
else
    echo "Email is invalid."
    exit 1
fi

# 13. Apache HTTP 404 errors

grep -E '^[^]]*\] "[^"]*" 404([[:space:]]|$)' apache.log > errors404.txt

cat errors404.txt

echo "Total 404 errors:"
wc -l < errors404.txt

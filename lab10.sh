
#!/bin/bash

# Laboratory work 10
# Group: KI-406
# Variant: 4

set -e

ROOT="Gnatyshyn"

# Enter email
read -r -p "Enter your email: " EMAIL

# Create directories
mkdir -p "$ROOT/BBB"
mkdir -p "$ROOT/CCC/GR1"
mkdir -p "$ROOT/DDD/GR2"

# Create files
printf '%s\n' "$EMAIL" > "$ROOT/CCC/GR1/Sviatoslav.txt"

printf 'Group: КІ-406\nDate: %s\n' "$(date +%d.%m.%Y)" \
  > "$ROOT/DDD/GR2/Gnatyshyn.txt"

# Copy files to the root directory
cp "$ROOT/CCC/GR1/Sviatoslav.txt" "$ROOT/"
cp "$ROOT/DDD/GR2/Gnatyshyn.txt" "$ROOT/"

echo "Directory structure:"
find "$ROOT" | sort

echo
echo "Group and date:"
cat "$ROOT/Gnatyshyn.txt"

# Validate email using regular expression
echo
echo "Email validation:"

if grep -Eq '^[[:alnum:]._%+-]+@[[:alnum:]-]+(\.[[:alnum:]-]+)+$' \
  "$ROOT/Sviatoslav.txt"; then
    echo "Email is valid."
else
    echo "Email is invalid."
fi

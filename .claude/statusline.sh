#!/bin/bash
input=$(cat)
model=$(echo "$input" | jq -r '.model.display_name // "Unknown"')
pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

if [ -z "$pct" ]; then
  printf "%s | Context: --" "$model"
  exit 0
fi

p=$(printf '%.0f' "$pct")
[ "$p" -gt 100 ] && p=100
[ "$p" -lt 0 ] && p=0
width=10
filled=$((p * width / 100))
empty=$((width - filled))
bar=""
for ((i=0; i<filled; i++)); do bar+="█"; done
for ((i=0; i<empty; i++)); do bar+="░"; done

if [ "$p" -ge 80 ]; then color="31"
elif [ "$p" -ge 50 ]; then color="33"
else color="32"; fi

printf "%s | \033[%sm%s\033[0m %s%%" "$model" "$color" "$bar" "$p"

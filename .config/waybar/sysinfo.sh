#!/bin/bash

# Calculate CPU
cpu=$(grep 'cpu ' /proc/stat | awk '{usage=($2+$4)*100/($2+$4+$5)} END {print int(usage)}')

# Calculate RAM
mem_used=$(free -h | awk '/^Mem:/ {print $3}' | sed 's/i//g')
mem_total=$(free -h | awk '/^Mem:/ {print $2}' | sed 's/i//g')
mem_pct=$(free | awk '/^Mem:/ {printf("%.0f", $3/$2 * 100)}')

# Line 1: Waybar Text (The icon you see on the bar)
echo ""

# Line 2: Waybar Tooltip (The text you see on hover)
echo "CPU: ${cpu}% | RAM: ${mem_used} / ${mem_total} (${mem_pct}%)"

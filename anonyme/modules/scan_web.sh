#!/bin/bash
target=$1
ua=$(shuf -n 1 /path/to/presets/user_agents.txt)
echo "[+] Scan web sur $target avec UA : $ua"
whatweb -a 3 -U "$ua" $target
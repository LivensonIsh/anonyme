#!/bin/bash
echo "[+] Purge des logs et historiques..."
journalctl --rotate
journalctl --vacuum-time=1h
rm -f ~/.bash_history ~/.zsh_history
unset HISTFILE
#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASHRC="$HOME/.bashrc"
SOURCE_LINE="source \"$SCRIPT_DIR/ps1.sh\""

# Só adiciona ao .bashrc se ainda não estiver lá
if ! grep -Fxq "$SOURCE_LINE" "$BASHRC" 2>/dev/null; then
  {
    echo ""
    echo "# BitBashKit - Bash PS1"
    echo "$SOURCE_LINE"
  } >> "$BASHRC"
  echo "Adicionado ao $BASHRC. Rode: source ~/.bashrc"
else
  echo "ps1.sh já está carregado em $BASHRC."
fi

#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOOLS_DIR="$ROOT_DIR/tools"
source "$ROOT_DIR/utils/colors.sh"

echo -e "   _   $(blue ' ___  _ _   ___          _    _  _  _ _   ' 1)$(normal)"
echo -e "  / \  $(blue '| _ )(_) |_| _ )__ _ ___| |_ | |/ /(_) |_ ' 1)$(normal)"
echo -e "  | |  $(blue '| _ \| |  _| _ \ _'"'"' (_-<| '"'"' \|   < | |  _|' 1)$(normal)"
echo -e "  | |  $(blue '|___/|_|\__|___/__,_|__/|_||_|_|\_\|_|\__|' 1)$(normal)"
echo -e "$(red) .$(normal)'-'$(red). "
echo -e " | | | $(normal) Select a bit to install:"

# Maps each subdir in tools/ that contains install.sh
mapfile -t AVAILABLE_TOOLS < <(
   find "$TOOLS_DIR" -mindepth 2 -maxdepth 2 -type f -name "install.sh" \
      | sort \
      | xargs -r -I{} dirname {} \
      | xargs -r -I{} basename {}
   )

   if [[ ${#AVAILABLE_TOOLS[@]} -eq 0 ]]; then
      echo " $(red) ERROR $(normal) Tool not found in $TOOLS_DIR"
      exit 1
   fi

   run_tool() {
      local tool="$1"
      local script="$TOOLS_DIR/$tool/install.sh"
      echo ""
      echo ">> Installing: $tool"
      bash "$script"
   }

for i in "${!AVAILABLE_TOOLS[@]}"; do
   printf "$(red) | | | $(normal) [%s] %s\n" "$((i + 1))" "${AVAILABLE_TOOLS[$i]}"
done
echo "$(red) | | | $(normal) [A] All"
echo "$(red) | | | $(normal) [Q] Quit"
echo "$(red) '---' $(normal)"

read -rp "Select tools (space-separated, e.g., 1 2): " choice

if [[ "$choice" == "q" || -z "$choice" ]]; then
   echo "Canceled."
   exit 0
fi

if [[ "$choice" == "a" ]]; then
   for tool in "${AVAILABLE_TOOLS[@]}"; do
      run_tool "$tool"
   done
   exit 0
fi

for idx in $choice; do
   if [[ "$idx" =~ ^[0-9]+$ ]] && (( idx >= 1 && idx <= ${#AVAILABLE_TOOLS[@]} )); then
      run_tool "${AVAILABLE_TOOLS[$((idx - 1))]}"
   else
      echo "$(red) ERROR $(normal)Invalid option: $idx (ignored)"
   fi
done


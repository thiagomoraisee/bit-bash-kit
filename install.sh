#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOOLS_DIR="$ROOT_DIR/tools"

echo "   _    ___  _ _   ___          _    _  _  _ _   "
echo "  / \  | _ )(_) |_| _ )__ _ ___| |_ | |/ /(_) |_ "
echo "  | |  | _ \| |  _| _ \ _' (_-<| ' \|   < | |  _|"
echo "  | |  |___/|_|\__|___/__,_|__/|_||_|_|\_\|_|\__|"
echo " .'-'. "
echo " | | |  Select a bit to install:"

# Maps each subdir in tools/ that contains install.sh
mapfile -t AVAILABLE_TOOLS < <(
   find "$TOOLS_DIR" -mindepth 2 -maxdepth 2 -type f -name "install.sh" \
      | sort \
      | xargs -r -I{} dirname {} \
      | xargs -r -I{} basename {}
   )

   if [[ ${#AVAILABLE_TOOLS[@]} -eq 0 ]]; then
      echo "Nenhuma ferramenta encontrada em $TOOLS_DIR"
      exit 1
   fi

   run_tool() {
      local tool="$1"
      local script="$TOOLS_DIR/$tool/install.sh"
      echo ""
      echo "==> Installing: $tool"
      bash "$script"
   }

# Direct mode: ./install.sh bash  ou  ./install.sh all
if [[ $# -gt 0 ]]; then
   if [[ "$1" == "all" ]]; then
      for tool in "${AVAILABLE_TOOLS[@]}"; do
         run_tool "$tool"
      done
   else
      for tool in "$@"; do
         if [[ -f "$TOOLS_DIR/$tool/install.sh" ]]; then
            run_tool "$tool"
         else
            echo "Warning: tool '$tool' not found in tools/" >&2
         fi
      done
   fi
   exit 0
fi

# Interactive mode:
for i in "${!AVAILABLE_TOOLS[@]}"; do
   printf " | | |  [%s] %s\n" "$((i + 1))" "${AVAILABLE_TOOLS[$i]}"
done
echo " | | |  [A] All"
echo " | | |  [Q] Quit"
echo " '---' "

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
      echo "Invalid option ignored: $idx"
   fi
done


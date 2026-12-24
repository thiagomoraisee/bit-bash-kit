# Color palette helpers for Bash PS1.
# Usage: $(color "string" [modifier])  -- modifier: 0=normal, 1=bold, 4=underline

_ansi_wrap() {
  local code="$1"
  local text="${2:-}"
  local is_ps1="${3:-0}"

  if [[ "$is_ps1" == "1" ]]; then
    printf '\[\033[%sm\]%s' "$code" "$text"
  else
    printf '\033[%sm%s' "$code" "$text"
  fi
}

normal() { _ansi_wrap "0" "${1:-}" "${2:-0}"; }
black()  { _ansi_wrap "${2:-0};30" "${1:-}" "${3:-0}"; }
red()    { _ansi_wrap "${2:-0};31" "${1:-}" "${3:-0}"; }
green()  { _ansi_wrap "${2:-0};32" "${1:-}" "${3:-0}"; }
yellow() { _ansi_wrap "${2:-0};33" "${1:-}" "${3:-0}"; }
blue()   { _ansi_wrap "${2:-0};34" "${1:-}" "${3:-0}"; }
purple() { _ansi_wrap "${2:-0};35" "${1:-}" "${3:-0}"; }
cyan()   { _ansi_wrap "${2:-0};36" "${1:-}" "${3:-0}"; }
white()  { _ansi_wrap "${2:-0};37" "${1:-}" "${3:-0}"; }

# Color palette helpers for Bash PS1.
# Usage: $(color "string" [modifier])  -- modifier: 0=normal, 1=bold, 4=underline

_color() {
  local code="$1"
  local text="${2:-}"
  printf '\[\033[%sm\]%s' "$code" "$text"
}

normal() { _color "0" "${1:-}"; }
black()  { _color "${2:-0};30" "${1:-}"; }
red()    { _color "${2:-0};31" "${1:-}"; }
green()  { _color "${2:-0};32" "${1:-}"; }
yellow() { _color "${2:-0};33" "${1:-}"; }
blue()   { _color "${2:-0};34" "${1:-}"; }
purple() { _color "${2:-0};35" "${1:-}"; }
cyan()   { _color "${2:-0};36" "${1:-}"; }
white()  { _color "${2:-0};37" "${1:-}"; }

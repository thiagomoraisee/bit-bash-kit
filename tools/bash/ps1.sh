SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../../utils/colors.sh"

__git_branch() {
  git branch --show-current 2>/dev/null
}

PS1="$(normal '[')$(blue '\u' 1)$(normal '@')$(cyan '\h' 1)$(normal '][')$(green '\w')$(normal ']')$(yellow ' $(__git_branch)')$(normal '\n → ') "

export PS1

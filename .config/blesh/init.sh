# 1. Kill the red background for errors
ble-face -s syntax_error 'fg=red'

# 2. Set your alias color to Blue
ble-face -s command_alias 'fg=blue'

# 3. Set your command color (Binaries)
ble-face -s command_file 'fg=cyan'

# 4. Fix Strings (Quoted text) and Quotation marks
ble-face -s syntax_quoted 'fg=green'
ble-face -s syntax_quotation 'fg=green,bold'

# 5. Fix Variables and Parameter expansion
ble-face -s syntax_varname 'fg=yellow,bold'
ble-face -s syntax_param_expansion 'fg=yellow,bold'

# 6. Set Comment color (must have space before #)
ble-face -s syntax_comment 'fg=244'

# Color-code valid folders
ble-face -s filename_directory 'fg=blue,underline'

# Color-code valid executable files or scripts
ble-face -s filename_executable 'fg=green,underline'

# Make ghost text a subtle, unobtrusive grey
ble-face -s auto_complete 'fg=238,bg=transparent'

# Highlight the currently selected tab menu item with a cyan background and black text
ble-face -s menu_complete_selected 'fg=black,bg=cyan'

# Machine identity: map hostname -> planet; prompt shows "<planet>@Sol"
declare -A _planet=(
  [fedora]='Earth'
  [moon]='Moon'
  # [otherhost]='Mars'
)
_planet_name=${_planet[$HOSTNAME]:-$HOSTNAME}

# Color per planet
case "$_planet_name" in
  Earth) _prompt_color='1;32' ;; # green
  Moon)  _prompt_color='1;34' ;; # blue
  *)     _prompt_color='1;31' ;; # red (fallback)
esac

# Directory as parent/base, with $HOME abbreviated to ~
_prompt_dir() {
  local p=${PWD/#"$HOME"/\~}
  if [[ $p == / || $p == '~' ]]; then printf '%s' "$p"; return; fi
  local base=${p##*/} parent=${p%/*}
  if [[ -z $parent ]]; then printf '%s' "$p"
  else printf '%s/%s' "${parent##*/}" "$base"; fi
}

_prompt_icon=$'\uf07b'

_prompt_set() {
  PS1="\[\e[${_prompt_color}m\][${_planet_name}@Sol ${_prompt_icon} $(_prompt_dir)]\$\[\e[0m\] "
}
PROMPT_COMMAND=(_prompt_set "${PROMPT_COMMAND[@]}")


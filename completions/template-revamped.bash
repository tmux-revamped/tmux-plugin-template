# shellcheck shell=bash

_template_revamped_reply() {
  local words
  words=$(compgen "$@") || :
  IFS=$'\n' read -r -d '' -a COMPREPLY <<<"${words}" || :
}

_template_revamped() {
  local cur prev
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD - 1]}"

  if [[ "${prev}" == --theme ]]; then
    _template_revamped_reply -W "kodougu catppuccin-mocha catppuccin-latte dracula nord gruvbox tokyo-night mono" -- "${cur}"
    return
  fi

  _template_revamped_reply -W "doctor version help --theme" -- "${cur}"
}

complete -F _template_revamped template-revamped

#!/usr/bin/env bats

# shellcheck source=test/helpers.bash
source "${BATS_TEST_DIRNAME:-.}/helpers.bash"

setup() {
  harness_setup
  ROOT="$(cd "${REVAMPED_TESTS_DIR}/.." && pwd)"
}

complete_words() {
  # shellcheck source=completions/template-revamped.bash
  source "${ROOT}/completions/template-revamped.bash"
  COMP_WORDS=("$@")
  COMP_CWORD=$(($# - 1))
  _template_revamped
  printf '%s\n' "${COMPREPLY[@]}"
}

@test "install - make install puts a working tool, its man page and completions under PREFIX" {
  # Arrange
  local prefix="${BATS_TEST_TMPDIR}/prefix with space"

  # Act
  make -s -C "${ROOT}" install PREFIX="${prefix}"

  # Assert
  run "${prefix}/bin/template-revamped" version
  [[ "${status}" -eq 0 ]]
  [[ "${lines[0]}" == template-revamped\ * ]]
  [[ -f "${prefix}/share/man/man1/template-revamped.1" ]]
  [[ -f "${prefix}/share/bash-completion/completions/template-revamped" ]]
  [[ -f "${prefix}/share/zsh/site-functions/_template-revamped" ]]
  [[ -f "${prefix}/share/fish/vendor_completions.d/template-revamped.fish" ]]
}

@test "install - a second install replaces the first" {
  # Arrange
  local prefix="${BATS_TEST_TMPDIR}/prefix"
  make -s -C "${ROOT}" install PREFIX="${prefix}"
  PREFIX="${prefix}" printf 'stale\n' >"${prefix}/share/template-revamped/lib/stale.sh"

  # Act
  make -s -C "${ROOT}" install PREFIX="${prefix}"

  # Assert
  [[ ! -e "${prefix}/share/template-revamped/lib/stale.sh" ]]
  [[ -x "${prefix}/bin/template-revamped" ]]
}

@test "install - bash completes the commands" {
  # Arrange
  local word=d

  # Act
  run complete_words template-revamped "${word}"

  # Assert
  [[ "${output}" == "doctor" ]]
}

@test "install - bash completes the themes after --theme" {
  # Arrange
  local word=no

  # Act
  run complete_words template-revamped --theme "${word}"

  # Assert
  [[ "${output}" == "nord" ]]
}

fish_complete() {
  fish -c "source \$argv[1]; complete -C \$argv[2]" "${ROOT}/completions/template-revamped.fish" "$1"
}

@test "install - fish completes the commands" {
  # Arrange
  local line="template-revamped d"

  # Act
  run fish_complete "${line}"

  # Assert
  [[ "${status}" -eq 0 ]]
  [[ "${output}" == $'doctor\tcheck this machine' ]]
}

@test "install - fish completes only the themes after --theme, never a file" {
  # Arrange
  local line="template-revamped --theme "
  local described=$'\tcolours of the terminal interface'

  # Act
  run fish_complete "${line}"

  # Assert
  [[ "${status}" -eq 0 ]]
  expected="$(printf "%s${described}\n" catppuccin-latte catppuccin-mocha dracula gruvbox kodougu mono nord tokyo-night)"
  [[ "${output}" == "${expected}" ]]
}

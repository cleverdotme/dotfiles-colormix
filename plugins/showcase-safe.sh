# Local gallery helpers for Bash 3.2+ and Zsh.
# These are synchronous, not timeout-wrapped. Their work is bounded instead:
# at most 24 sanitized bytes, shell built-ins only; no files, network, jobs or eval.
# Keep expensive work out of PS1; use Colormix's bounded provider snapshots.

_colormix_showcase_label() {
  local LC_ALL=C
  local input=${1-} output='' char shortened=''
  input=${input:0:25}
  if [[ ${#input} -gt 24 ]]; then
    shortened='...'
  fi
  input=${input:0:24}
  while [[ -n "$input" ]]; do
    char=${input:0:1}
    input=${input:1}
    # Reject escapes, control bytes and shell/Zsh prompt syntax, including %.
    case "$char" in
      [a-zA-Z0-9._-]) output="${output}${char}" ;;
      *) output="${output}_" ;;
    esac
  done
  printf '%s%s' "$output" "$shortened"
}

_colormix_ps1_showcase_project() {
  local directory=${PWD-}
  if [[ "$directory" == "${HOME-}" ]]; then
    printf '~'
  elif [[ "$directory" == / ]]; then
    printf '/'
  else
    _colormix_showcase_label "${directory##*/}"
  fi
}

_colormix_ps1_showcase_user() {
  _colormix_showcase_label "${USER:-user}"
}

# This is a decorative user-supplied label, NOT a verified Kubernetes context,
# cloud identity, connection status or authorization boundary.
_colormix_ps1_showcase_context() {
  _colormix_showcase_label "${COLORMIX_SHOWCASE_CONTEXT:-local}"
}

_colormix_ps1_showcase_venv() {
  local environment=${VIRTUAL_ENV-}
  # An absent virtual environment intentionally produces no label.
  [[ -n "$environment" ]] || return 0
  environment=${environment%/}
  _colormix_showcase_label "${environment##*/}"
}

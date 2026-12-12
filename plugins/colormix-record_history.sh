function _colormix_ps1_record_history(){
  local sum last
  sum=$(printf '%s\n' "$COLORMIX_PROFILE $COLORMIX_COLOR${COLORMIX_VARIANT:+ $COLORMIX_VARIANT}" | base64 | tr -d '\n') || return
  touch ~/.colormix_history || return
  last=$(tail -n 1 ~/.colormix_history) || return
  if [[ "$last" != "$sum" ]]; then
    printf '%s\n' "$sum" >> ~/.colormix_history || return
  fi
}

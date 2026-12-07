function _colormix_ps1_git_clean(){
      if [[ "${_colormix_prompt_data_loaded:-0}" != "1" ]]; then
        if command -v git >/dev/null 2>&1; then
          local git_status
          if git_status=$(git status --porcelain 2>/dev/null) && [[ -n "$git_status" ]]; then
            printf ' ★ '
          fi
        fi
        return
      fi
      if [[ "${_colormix_prompt_git_stale:-0}" == "1" ]]; then
        printf '%s' "${_colormix_prompt_git_dirty:-}"
      elif [[ "${_colormix_prompt_git_known:-0}" != "1" ]]; then
        command -v git >/dev/null 2>&1 && printf '?'
      elif [[ "${_colormix_prompt_git_repo:-0}" == "1" ]]; then
        printf '%s' "${_colormix_prompt_git_dirty:-}"
      fi
    }

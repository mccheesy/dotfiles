# Ensure VS Code shell integration hooks run in a stable order with async prompts (Pure, etc.).

if [[ "$TERM_PROGRAM" == "vscode" || -n "$VSCODE_SHELL_INTEGRATION" ]]; then
  autoload -Uz add-zsh-hook

  __vsc_fix_hook_order() {
    # Move VS Code precmd hook to the END so its prompt markers are emitted last
    if (( ${precmd_functions[(I)__vsc_precmd]} )); then
      precmd_functions=(${precmd_functions:#__vsc_precmd} __vsc_precmd)
    fi

    # Move VS Code preexec hook to the FRONT so "command started" is recorded early
    if (( ${preexec_functions[(I)__vsc_preexec]} )); then
      preexec_functions=(__vsc_preexec ${preexec_functions:#__vsc_preexec})
    fi

    # Run once, then remove ourselves
    add-zsh-hook -d precmd __vsc_fix_hook_order
  }

  # Run at the first prompt (after all late hook registrations are done)
  add-zsh-hook precmd __vsc_fix_hook_order
fi
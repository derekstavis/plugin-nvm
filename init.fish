function init -a path --on-event init_nvm
  set -q NVM_DIR; or set -gx NVM_DIR ~/.nvm
  set -gx NVM_DIR (string replace -r '(?<=.)/+$' '' -- $NVM_DIR)
  set -g nvm_prefix $NVM_DIR

  # Homebrew links nvm at <its folder>/opt/nvm; asking brew for that path takes 15 ms per call
  set -l brewed (string replace -r '/bin/brew$' '/opt/nvm' -- (command -s brew))
  test -e "$brewed/nvm.sh"; and set -g nvm_prefix $brewed

  # loading nvm.sh takes over 100 ms, so the default Node goes on PATH without it
  set -l node (__nvm_default)
  if test -n "$node"
    set -gx NVM_BIN $node/bin
    set -gx NVM_INC $node/include/node
    # nvm.sh moves its Node to the front even when PATH already has it further back
    set -l index (contains -i -- $NVM_BIN $PATH); and set -e PATH[$index]
    set -gx PATH $NVM_BIN $PATH
  else if type -q fenv
    fenv source $nvm_prefix/nvm.sh >/dev/null 2>&1
  end
end

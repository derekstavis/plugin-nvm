function init -a path --on-event init_nvm
  if type -q fenv
    set -q NVM_DIR; or set -gx NVM_DIR ~/.nvm
    set -g nvm_prefix $NVM_DIR

    # Homebrew links nvm at <its folder>/opt/nvm; asking brew for that path takes 15 ms per call
    set -l brewed (string replace -r '/bin/brew$' '/opt/nvm' -- (command -s brew))
    test -e "$brewed/nvm.sh"; and set -g nvm_prefix $brewed

    fenv source $nvm_prefix/nvm.sh >/dev/null 2>&1
  end

end

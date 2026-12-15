function __nvm_default -d "Print the folder of the default Node when it can be found without loading nvm.sh"
  set -l nodes $NVM_DIR/versions/node
  set -l want default

  # an alias may name another alias: default -> lts/* -> lts/krypton -> v24.1.0
  for step in 1 2 3 4 5
    test -f $NVM_DIR/alias/$want; or break
    read want < $NVM_DIR/alias/$want
  end

  set -l dirs $nodes/v*
  set -q dirs[1]; or return 1
  set -l names (string replace -r '.*/' '' -- $dirs)
  if not contains -- $want node stable
    string match -qr '^v?(?<number>\d+(\.\d+){0,2})$' -- $want; or return 1
    set names (string match -r -- '^v'(string escape --style=regex -- $number)'(?:\.|$).*' $names)
  end

  set -l newest (printf '%s\n' $names | sort -t. -k1.2,1n -k2,2n -k3,3n | tail -1)
  test -n "$newest"; and test -x $nodes/$newest/bin/node; and echo $nodes/$newest
end

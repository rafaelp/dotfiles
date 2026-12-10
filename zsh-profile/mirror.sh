# Mirror Mind needs Node 24, and its hooks need the real `mirror-hook`. On their own they take
# the first `node` and `mirror-hook` on the PATH: mise can make that `node` an older one (Node 22
# for the Joplin CLI, for example), and `mirror-hook` a mise shim, which Node cannot run.
if command -v mise >/dev/null 2>&1; then
  mirror_bin="$(mise where node@24 2>/dev/null)/bin"
  if [ -x "$mirror_bin/node" ] && [ -x "$mirror_bin/mirror-hook" ]; then
    export MIRROR_NODE="$mirror_bin/node"
    export MIRROR_BIN="$mirror_bin"
  fi
  unset mirror_bin
fi

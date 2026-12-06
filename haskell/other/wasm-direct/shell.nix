# import "https://gitlab.haskell.org/ghc/ghc-wasm-meta/-/archive/haskell-updates/ghc-wasm-meta-master.tar.gz"
with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/haskell-updates.zip") {};
runCommand "haskell" {
    buildInputs = [
        #clang
        #llvm
        #emscripten
        #binaryen
        gcc # for strip
        haskell.compiler.ghc9142
        cabal-install
    ];
} ""

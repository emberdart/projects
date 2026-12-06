with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/haskell-updates.zip") {};
runCommand "haskell" {
    buildInputs = [
        haskell.compiler.ghc9142
        cabal-install
    ];
} ""

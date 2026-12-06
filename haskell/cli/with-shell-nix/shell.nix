with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/haskell-updates.zip") {};
runCommand "cli" {
    buildInputs = [
        haskell.compiler.ghc9142
        cabal-install
    ];
} ""

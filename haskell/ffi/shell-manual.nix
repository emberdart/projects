with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/haskell-updates.zip") {};
runCommand "ffi" {
    buildInputs = [
        pkgsMusl.gcc
        pkgsStatic.libffi
        pkgsStatic.gmp
        musl
        pkgsMusl.haskell.compiler.ghc9142
        cabal-install
    ];
} ""
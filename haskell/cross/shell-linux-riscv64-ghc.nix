with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/haskell-updates.zip") {};
runCommand "haskell-cross-linux-riscv64" {
    buildInputs = [
      pkgsCross.riscv64.pkgsBuildHost.haskell.compiler.ghc9142
    ];
} ""

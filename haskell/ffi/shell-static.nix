with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/haskell-updates.zip") {};
runCommand "ffi" {
    buildInputs = [
        pkgsStatic.gcc
        pkgsStatic.libffi
        pkgsStatic.gmp
        musl
        # pkgsStatic.haskell.compiler.ghc9
        # unstable.pkgsStatic.pkgsBuildHost.haskell.compiler.ghc9142
        # pkgsCross.x86_64-embedded.pkgsBuildHost.haskell.compiler.ghc9142
        #pkgsStatic.pkgsBuildHost.haskell.compiler.ghc9142
        (pkgsMusl.haskell.compiler.ghc9142.overrideDerivation (f: { enableRelocatedStaticLibs = true; }))
        cabal-install
    ];
} ""
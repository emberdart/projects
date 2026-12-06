with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/haskell-updates.zip") {};
runCommand "ffi" {
    buildInputs = [
        pkgsCross.mingwW64.pkgsBuildHost.gcc
        pkgsCross.mingwW64.pkgsBuildHost.libffi
        pkgsCross.mingwW64.pkgsBuildHost.gmp
        # pkgsStatic.haskell.compiler.ghc9
        # unstable.pkgsStatic.pkgsBuildHost.haskell.compiler.ghc9142
        pkgsCross.mingwW64.pkgsBuildHost.haskell.compiler.ghc9142
        # (pkgsMusl.haskell.compiler.ghc9142.overrideDerivation (f: { enableRelocatedStaticLibs = true; }))
    ];
} ""
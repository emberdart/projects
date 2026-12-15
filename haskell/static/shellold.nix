with import <nixpkgs> {
    config = {
        allowUnsupportedSystem = true; # static elfutils requires this
    };
};
runCommand "static" {
    buildInputs = [
        cabal-install
        pkgsStatic.gmp
        pkgsStatic.libffi
        pkgsStatic.elfutils
        pkgsMusl.gcc # does a pkg-config?
        # pkgsStatic.gcc # does a pkg-config?
        pkgsMusl.haskell.compiler.ghc9142
    ];
} ""
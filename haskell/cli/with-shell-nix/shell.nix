with import <nixpkgs> {};
runCommand "cli" {
    buildInputs = [
        haskell.compiler.ghc9142
        cabal-install
    ];
} ""

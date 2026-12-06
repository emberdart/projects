with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/haskell-updates.zip") {};
# needs mkShell in order to use headers/etc. from deps! how do we do that from nix-shell
let cabalPkgs = [
    # { name = "apply-refact"; exe = "refactor"; ver = "0.15.0.0"; }
    { name = "cabal-add"; ver = "0.2.1"; }
    { name = "cabal-fmt"; ver = "0.1.12"; }
    { name = "doctest"; exe = "cabal-doctest"; ver = "0.25.0.2"; flags = "-fcabal-doctest"; }
    { name = "ghcid"; ver = "1.0.0"; }
    # { name = "ghci-dap"; ver = "0.0.27.0"; } # some stuff changed? can no longer compile it
    # { name = "krank"; ver = "0.3.1"; flags = "--allow-newer=template-haskell"; } # no pcre
    # { name = "haskell-debugger"; ver = "0.15.0.0"; exe = "hdb"; } # file-io or directory or something - confusing OsPath with String
    # { name = "haskell-debug-adapter"; ver = "0.0.42.0"; flags = "--allow-newer=aeson,bytestring,containers,deepseq,template-haskell,time"; } # file path issue
    # { name = "haskell-language-server"; ver = "2.15.0.0"; flags = "--allow-newer=containers,deepseq,ghc,hiedb,template-haskell,time,websockets"; } # hie-bios file path issue
    { name = "hasktags"; ver = "0.73.0"; }
    # { name = "hindent"; ver = "6.3.0"; flags = "--allow-newer=ghc-lib-parser"; } # these do not compile
    { name = "hlint"; ver = "3.10"; flags = "--allow-newer=template-haskell"; }
    { name = "hoogle"; ver = "5.0.19.0"; flags = "--allow-newer=template-haskell"; }
    { name = "hpack"; ver = "0.39.6"; flags = "--allow-newer=template-haskell"; }
    { name = "implicit-hie"; exe = "gen-hie"; ver = "0.1.4.0"; flags = "--allow-newer=bytestring,template-haskell"; }
    # { name = "stan"; ver = "0.2.1.0"; }
    # { name = "stylish-haskell"; ver = "0.15.1.0"; flags = "--allow-newer=template-haskell"; } # no builds
]; in
mkShell rec {
    packages = [
        haskell.compiler.ghc9142
        cabal-install
        cairo.dev
        expat
        pkg-config
        libxdmcp # ???
        zlib.dev
        # krank
            ];
        shellHook = ''
        cabal update >/dev/null
        set -euo pipefail
        ${lib.concatStringsSep "\n" (builtins.map ({name, exe ? name, ver, flags ? ""}:
            "[[ -f $HOME/.local/bin/${exe} ]] || cabal install ${name}-${ver} --overwrite-policy=always ${flags} >&2"
        ) cabalPkgs)}
        export PATH="~/.local/bin:$PATH"
        # gen-hie > hie.yaml
        # for i in $(find . -type f | grep -v "dist-*"); do krank $i || : >&2; done
    '';
}
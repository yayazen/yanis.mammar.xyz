{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    haskell.compiler.ghc9103
    cabal-install
    zlib
  ];
}

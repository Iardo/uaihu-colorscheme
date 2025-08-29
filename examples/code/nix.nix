# comment
{ pkgs ? import <nixpkgs> { }, lib, ... }:

let
  VERSION = "1.2.3";
  inputs = with pkgs; [ git curl ];
  double = x: x * 2;
in
pkgs.stdenv.mkDerivation rec {
  pname = "example";
  version = VERSION;
  src = ./.;
  buildInputs = inputs ++ [ pkgs.openssl ];
  enabled = true;
  count = double 21;
  path = /etc/nixos;
  url = https://example.com;

  buildPhase = ''
    echo "Building ${pname} ${version}"
    make -j$NIX_BUILD_CORES
  '';

  meta = {
    description = "Example \"package\"";
    license = lib.licenses.mit;
    platforms = if pkgs.stdenv.isLinux then [ "x86_64-linux" ] else [ ];
  };

  inherit (pkgs) hello;
  assert enabled;
}

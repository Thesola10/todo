{ pkgs, stdenv, lib, ocaml-ng, ... }:

ocaml-ng.ocamlPackages_4_14.buildOasisPackage {
  pname = "todo";
  version = "0.0.1";

  minimalOCamlVersion = "4.08.1";

  buildInputs = with ocaml-ng.ocamlPackages_4_14;
    [ findlib
      batteries
      uuidm
      ounit
      ocaml_oasis
      ocamlbuild
    ];

  prePatch = with ocaml-ng.ocamlPackages_4_14; ''
    sed -i 's|^#use "topfind"|#use "${findlib}/lib/ocaml/${ocaml.version}/site-lib/topfind"|' setup.ml
  '';

  src = ./.;
}

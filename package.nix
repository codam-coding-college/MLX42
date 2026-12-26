{
  stdenv,
  lib,
  fetchFromGitHub,
  cmake,
  glfw,
}:
let
  owner = "codam-coding-college";
  pname = "mlx42";
  version = "2.4.2";
in
stdenv.mkDerivation {
  inherit pname version;

  src = fetchFromGitHub {
    inherit owner;
    repo = pname;
    rev = version;
    sha256 = "15jcgxydhqc5vwnya2kf6zhvfnp8vjzlxs4d6wvczfsvddsh7k10";
  };
  postPatch = ''
    patchShebangs tools/
  '';
  buildInputs = [
    cmake
    glfw
  ];
  meta = {
    description = "Performant and cross-platform C/C++ graphics library for use at Codam/42";
    homepage = "https://github.com/codam-coding-college/mlx42";
    platforms = lib.platforms.all;
    license = lib.licenses.lgpl2Only;
  };
}

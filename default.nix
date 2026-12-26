{
  pkgs ? import <nixpkgs> { },
}:
rec {
  mlx42 = pkgs.callPackage ./package.nix { };
  default = mlx42;
}

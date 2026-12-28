{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      perSystem =
        { pkgs, ... }:
        let
          inherit (pkgs) lib callPackage;
          blood = callPackage ./nix/blood.nix { };
          scripts = lib.packagesFromDirectoryRecursive {
            callPackage = lib.callPackageWith (pkgs // { inherit blood; });
            directory = ./nix/scripts;
          };
          dev = callPackage ./nix/package.nix {
            inherit blood;
          };
          shell = callPackage ./nix/shell.nix {
            inherit blood;
          };
        in
        {
          packages = scripts // {
            default = dev;
            inherit blood;
          };
          devShells = {
            default = shell;
          };
        };
    };
}

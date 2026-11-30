{ lib, pkgs, ... }:
let
  pathTool = import ../tool/path.nix { };
  services = pathTool.mapSubdirsWithFile {
    dir = ./.;
    fileName = "default.nix";
    missingMessage = name: "service ${name} is missing default.nix";
    value = _: path: path;
  };
in
{
  imports = builtins.attrValues services;
  config._module.args.nixlibSecretHelpers = import ../tool/secret { inherit lib pkgs; };
}

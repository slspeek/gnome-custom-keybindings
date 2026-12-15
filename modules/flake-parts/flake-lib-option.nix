# flake-lib-option.nix
{ lib, ... }:
{
  options.flake.lib = lib.mkOption {
    type = lib.types.attrsOf lib.types.unspecified;
    default = { };
    description = "Library functions exposed on flake outputs.";
  };
}

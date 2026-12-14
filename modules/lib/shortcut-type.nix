{ inputs, ... }:
let
  lib = inputs.nixpkgs.lib;
  shortcut = lib.types.submodule (
    { name, ... }: {
      options = {
        enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Whether this keyboard shortcut should be active.";
        };
        name = lib.mkOption {
          type = lib.types.str;
          default = name;
          description = "Display name of the shortcut in GNOME Settings.";
        };
        command = lib.mkOption {
          type = lib.types.str;
          description = "Command to execute when the shortcut is triggered.";
        };
        binding = lib.mkOption {
          type = lib.types.str;
          description = "GNOME keybinding string, e.g. \"<Control><Alt>t\".";
        };
      };
    }
  );
in
{
  flake.lib.shortcut = shortcut;
}

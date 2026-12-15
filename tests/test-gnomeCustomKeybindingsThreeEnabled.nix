{ gnomeCustomKeybindings, pkgs, ... }:
let
  inherit (pkgs) lib;
  dconfMockModule = {
    options.dconf.settings = lib.mkOption {
      type = lib.types.attrsOf lib.types.anything;
      default = { };
    };
    options.dconf.enable = lib.mkEnableOption "dconf enable";
  };
  evaluated = lib.evalModules {
    modules = [
      dconfMockModule
      gnomeCustomKeybindings
      {
        my.gnome.shortcuts.enable = true;
        my.gnome.shortcuts.items = {
          tweaks = {
            command = "gnome-tweaks";
            binding = "<Super><Shift>i";
          };
        };
      }
      {
        _module.args = { inherit pkgs; };
      }
    ];
  };
in
{
  testDconfEnabled = {
    expr = evaluated.config.dconf.enable;
    expected = true;
  };

  testEnabled = {
    expr = evaluated.config.my.gnome.shortcuts.enable;
    expected = true;
  };

  testEmptySettings = {
    expr = evaluated.config.dconf.settings;
    expected = {
      "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2" = {
        name = "tweaks";
        command = "gnome-tweaks";
        binding = "<Super><Shift>i";
      };
      "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1" = {
        binding = "<Control><Alt>t";
        command = "${pkgs.gnome-terminal}/bin/gnome-terminal";
        name = "Terminal";
      };
      "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
        binding = "<Super>d";
        command = "${pkgs.gnome-control-center}/bin/gnome-control-center display";
        name = "Display settings";
      };
      "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings" = [
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/"
      ];
    };
  };
}

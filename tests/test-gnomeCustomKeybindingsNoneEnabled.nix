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
        my.gnome.shortcuts.items = { };
        my.gnome.shortcuts.items.terminal.enable = false;
        my.gnome.shortcuts.items.displaySettings.enable = false;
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
    expected = { };
  };
}

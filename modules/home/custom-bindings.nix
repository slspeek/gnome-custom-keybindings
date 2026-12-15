inputs: {
  flake.homeModules = {
    gnomeCustomKeybindings =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      let
        cfg = config.my.gnome.shortcuts;
        shortcutSubmodule = inputs.self.lib.shortcut;
        enabledShortcuts = lib.filterAttrs (_: v: v.enable) cfg.items;
      in
      {
        options.my.gnome.shortcuts = {
          enable = lib.mkEnableOption "managed GNOME custom shortcuts";

          items = lib.mkOption {
            type = lib.types.attrsOf shortcutSubmodule;
            default = { };
            description = "Definitions of GNOME custom keyboard shortcuts.";
          };
        };
        config = lib.mkIf cfg.enable {
          my.gnome.shortcuts.items = {
            terminal = {
              name = lib.mkDefault "Terminal";
              command = lib.mkDefault "${pkgs.gnome-terminal}/bin/gnome-terminal";
              binding = lib.mkDefault "<Control><Alt>t";
            };
            displaySettings = {
              name = lib.mkDefault "Display settings";
              command = lib.mkDefault "${pkgs.gnome-control-center}/bin/gnome-control-center display";
              binding = lib.mkDefault "<Super>d";
            };
          };
          dconf.enable = true;
          dconf.settings = inputs.self.lib.mkSettings (builtins.attrValues enabledShortcuts);
        };
      };
    default = inputs.self.homeManagerModules.gnomeCustomKeybindings;
  };
}

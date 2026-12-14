inputs: {
  flake.homeManagerModules = {
    gnomeCustomKeybindings =
      {
        config,
        lib,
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
              command = lib.mkDefault "gnome-terminal";
              binding = lib.mkDefault "<Control><Alt>t";
            };
            browser = {
              name = lib.mkDefault "Browser";
              command = lib.mkDefault "xdg-open https://";
              binding = lib.mkDefault "<Super>b";
            };
          };
          dconf.enable = true;
          dconf.settings = inputs.self.lib.mkSettings (builtins.attrValues enabledShortcuts);
          # home.packages = with pkgs; [
          #   dconf
          # ];
        };

      };
    default = inputs.self.homeManagerModules.gnomeCustomKeybindings;
  };
}

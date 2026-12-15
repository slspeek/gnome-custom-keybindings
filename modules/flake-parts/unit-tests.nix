{ inputs, ... }: {
  imports = [ inputs.nix-unit.modules.flake.default ];
  perSystem = { pkgs, ... }: {
    nix-unit.inputs = {
      # NOTE: a `nixpkgs-lib` follows rule is currently required
      inherit (inputs)
        flake-parts
        import-tree
        nixpkgs
        nix-unit
        self
        treefmt-nix
        ;
    };
    # Tests specified here may refer to system-specific attributes that are
    # available in the `perSystem` context
    nix-unit.tests = {
      mkSettings = import ../../tests/test-mkSettings.nix {
        mkSettings = inputs.self.lib.mkSettings;
      };
      gnomeCustomKeybindingsNoneEnabled = import ../../tests/test-gnomeCustomKeybindingsNoneEnabled.nix {
        gnomeCustomKeybindings = inputs.self.homeModules.gnomeCustomKeybindings;
        inherit pkgs;
      };
      gnomeCustomKeybindingsOneEnabled = import ../../tests/test-gnomeCustomKeybindingsOneEnabled.nix {
        gnomeCustomKeybindings = inputs.self.homeModules.gnomeCustomKeybindings;
        inherit pkgs;
      };
      gnomeCustomKeybindingsTwoEnabled = import ../../tests/test-gnomeCustomKeybindingsTwoEnabled.nix {
        gnomeCustomKeybindings = inputs.self.homeModules.gnomeCustomKeybindings;
        inherit pkgs;
      };
      gnomeCustomKeybindingsThreeEnabled =
        import ../../tests/test-gnomeCustomKeybindingsThreeEnabled.nix
          {
            gnomeCustomKeybindings = inputs.self.homeModules.gnomeCustomKeybindings;
            inherit pkgs;
          };
    };
  };
}

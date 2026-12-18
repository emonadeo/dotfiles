{ inputs, ... }:
{
  # BUG: Because Karabiner Elements is broken and poorly maintained in both `nixpkgs` and `nix-darwin`,
  # it has to be manually installed. See <https://github.com/nix-darwin/nix-darwin/issues/1041>
  flake.darwinModules.karabiner = {
    imports = [ inputs.home-manager.darwinModules.home-manager ];

    # home-manager errors if I don't specify this (even if I specify it in home-manager)
    users.users.emonadeo = {
      name = "emonadeo";
      home = "/Users/emonadeo";
      isHidden = false;
    };

    home-manager = {
      useGlobalPkgs = true;
      users.emonadeo = {
        home = {
          file = {
            karabiner-config = {
              force = true;
              recursive = true;
              source = ../../karabiner;
              target = ".config/karabiner";
            };
          };
        };

        home.stateVersion = "27.05";
      };
    };
  };
}

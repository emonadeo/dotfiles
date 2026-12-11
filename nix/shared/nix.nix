{
  flake.sharedModules.nix = { pkgs, ... }: {
    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        substituters = [
          "https://cache.forall.systems/"
          "https://cache.manic.systems"
          "https://cache.nixos.org"
          "https://niri.cachix.org"
          "https://nix-community.cachix.org"
        ];
        trusted-public-keys = [
          "cache.forall.systems:5PmD7QO4MSF8YgyRZtkSGXRDo96H3bybIf2SsQh8ScI="
          "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
          "niri.cachix.org-1:Wv0OmO7PsuocRKzfDoJ3mulSl7Z6oezYhGhR+3W2964="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        ];
      };
      gc.automatic = true;
      optimise.automatic = true;
    };

    nixpkgs.config.allowUnfree = true;

    # pinning system for nix inputs
    environment.systemPackages = [ pkgs.tack ];
  };
}

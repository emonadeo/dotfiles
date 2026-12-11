{
  outputs =
    { self, ... }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
    in
    inputs.flake-parts.lib.mkFlake
      {
        # HACK: Workaround for flake-parts erroring without `nixpkgs` as a flake input.
        # See <https://github.com/hercules-ci/flake-parts/pull/357#issuecomment-5912671130>
        # and <https://github.com/manic-systems/tack/issues/263>
        inherit inputs;
        self = self // {
          inherit inputs;
        };
      }
      (
        { lib, ... }:
        {
          imports = [
            (inputs.import-tree ./nix)
            inputs.wrappers.flakeModules.wrappers
          ];

          # TODO: Should this be defined elsewhere?
          options.flake = {
            lib = lib.mkOption { };
            darwinModules = lib.mkOption { };
            sharedModules = lib.mkOption { };
          };

          config = {
            systems = [
              "x86_64-linux"
              "aarch64-linux"
              "aarch64-darwin"
            ];
            # Do not build packages from wrappers by default
            perSystem = { system, ... }: {
              _module.args.pkgs = import inputs.nixpkgs {
                inherit system;
                config.allowUnfree = true;
                overlays = [
                  inputs.affinity.overlays.default
                  inputs.nur.overlays.default
                ];
              };
              wrappers.control_type = "build";
            };
          };
        }
      );
}

{ lib, moduleWithSystem, ... }:
{
  flake.sharedModules.urw-base35-fonts = moduleWithSystem (
    _perSystem@{ self', ... }:
    _nixos@{ config, pkgs, ... }:
    let
      cfg = config.urw-base35-fonts;
    in
    {
      options.urw-base35-fonts = {
        enable = lib.mkEnableOption "urw-base35-fonts";
        enableSubstitutions = lib.mkOption {
          default = pkgs.stdenv.hostPlatform.isLinux;
          example = false;
          description = "
            Whether to enable substituting the 35 fonts required by
            Adobe Postscript Language Level 2 with URW alternatives.
            Always disabled on darwin.
          ";
        };
        package = lib.mkOption {
          default = self'.packages.urw-base35-fonts;
        };
      };
      config = lib.mkIf cfg.enable {
        fonts = {
          packages = [ cfg.package ];
        }
        // lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
          fontconfig = {
            aliases = lib.mkIf cfg.enableSubstitutions {
              # Bookman
              "ITC Bookman" = {
                binding = "same";
                accept = [ "URW Bookman" ];
              };
              "Bookman Old Styles" = {
                binding = "same";
                accept = [ "URW Bookman" ];
              };
              "TeX Gyre Bonum" = {
                binding = "same";
                accept = [ "URW Bookman" ];
              };
              # C059
              "New Century Schoolbook" = {
                binding = "same";
                accept = [ "C059" ];
              };
              "Century Schoolbook" = {
                binding = "same";
                accept = [ "C059" ];
              };
              "Century" = {
                binding = "same";
                accept = [ "C059" ];
              };
              "TeX Gyre Schola" = {
                binding = "same";
                accept = [ "C059" ];
              };
              # D050000L
              "ITC Zapf Dingbats" = {
                binding = "same";
                accept = [ "D050000L" ];
              };
              "ITC Zapf Dingbats Std" = {
                binding = "same";
                accept = [ "D050000L" ];
              };
              "Zapf Dingbats" = {
                binding = "same";
                accept = [ "D050000L" ];
              };
              # URW Gothic
              "ITC Avant Garde Gothic" = {
                binding = "same";
                accept = [ "URW Gothic" ];
              };
              "TeX Gyre Adventor" = {
                binding = "same";
                accept = [ "URW Gothic" ];
              };
              # Nimbus Mono PS
              "Courier" = {
                binding = "same";
                accept = [ "Nimbus Mono PS" ];
              };
              "TeX Gyre Cursor" = {
                binding = "same";
                accept = [ "Nimbus Mono PS" ];
              };
              # Nimbus Roman
              "Times" = {
                binding = "same";
                accept = [ "Nimbus Roman" ];
              };
              "TeX Gyre Termes" = {
                binding = "same";
                accept = [ "Nimbus Roman" ];
              };
              # Nimbus Sans
              "Helvetica" = {
                binding = "same";
                accept = [ "Nimbus Sans" ];
              };
              "Helvetica Narrow" = {
                binding = "same";
                accept = [ "Nimbus Sans Narrow" ];
              };
              "TeX Gyre Heros" = {
                binding = "same";
                accept = [ "Nimbus Sans" ];
              };
              "TeX Gyre Heros Cn" = {
                binding = "same";
                accept = [ "Nimbus Sans Narrow" ];
              };
              # P052
              "Palatino" = {
                binding = "same";
                accept = [ "P052" ];
              };
              "Palatino Linotype" = {
                binding = "same";
                accept = [ "P052" ];
              };
              "TeX Gyre Pagella" = {
                binding = "same";
                accept = [ "P052" ];
              };
              # Standard Symbols PS
              "Symbol" = {
                binding = "same";
                accept = [ "Standard Symbols PS" ];
              };
              "SymbolNeu" = {
                binding = "same";
                accept = [ "Standard Symbols PS" ];
              };
              "Symbol Neu for Powerline" = {
                binding = "same";
                accept = [ "Standard Symbols PS" ];
              };
              # Z003
              "ITC Zapf Chancery" = {
                binding = "same";
                accept = [ "Z003" ];
              };
              "TeX Gyre Chorus" = {
                binding = "same";
                accept = [ "Z003" ];
              };
            };
          };
        };
      };
    }
  );
}

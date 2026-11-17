{
  lib,
  moduleWithSystem,
  self,
  ...
}:
{
  flake.sharedModules.fonts = moduleWithSystem (
    _perSystem@{ config, self', ... }:
    _shared@{ pkgs, ... }:
    {
      imports = [ self.sharedModules.urw-base35-fonts ];
      urw-base35-fonts.enable = true;

      # TODO: Tidy
      fonts = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
        enableDefaultPackages = false;
        packages = map (font: font.package) (
          builtins.concatLists [
            config.fonts.emoji
            config.fonts.monospace
            config.fonts.sans
            config.fonts.serif
          ]
        );
        fontconfig = {
          localConf = # xml
            ''
              <?xml version="1.0"?>
              <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
              <fontconfig>
                <match target="pattern">
                  <test qual="any" name="family"><string>Segoe UI</string></test>
                  <edit name="family" mode="assign" binding="same"><string>${(builtins.elemAt config.fonts.sans 0).name}</string></edit>
                </match>
                ${lib.concatStrings (
                  builtins.map
                    (
                      font: # xml
                      ''
                        <match target="font">
                          <test name="family" compare="eq" ignore-blanks="true">
                            <string>${font.name}</string>
                          </test>
                          <edit name="fontfeatures" mode="append">
                            ${font.features.fontconfig or ""}
                          </edit>
                        </match>
                      '')
                    (
                      builtins.filter (builtins.hasAttr "features") (
                        builtins.concatLists [
                          config.fonts.emoji
                          config.fonts.monospace
                          config.fonts.sans
                          config.fonts.serif
                        ]
                      )
                    )
                )}
              </fontconfig>
            '';
          defaultFonts = {
            emoji = map (font: font.name) config.fonts.emoji;
            monospace = map (font: font.name) config.fonts.monospace;
            sansSerif = map (font: font.name) config.fonts.sans;
            serif = map (font: font.name) config.fonts.serif;
          };
          hinting.enable = true;
          subpixel = {
            rgba = "rgb";
          };
        };
      };
    }
  );
}

{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      packages.urw-base35-fonts = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
        pname = "urw-base35-fonts";
        version = "2026.09.10";
        src = inputs.urw-base35-fonts;
        nativeBuildInputs = [ pkgs.installFonts ];
      });
    };
}

{ withSystem, ... }:
{
  flake.packages."x86_64-linux".macos26-cursors = withSystem "x86_64-linux" (
    { pkgs, ... }:
    pkgs.stdenvNoCC.mkDerivation rec {
      pname = "macos26-cursors";
      version = "1.2";
      src = "${
        pkgs.fetchzip {
          url = "https://github.com/witt-bit/MacOS-Tahoe-Cursor/releases/download/${version}/MacOS-Tahoe-Cursor.zip";
          hash = "sha256-yr5GXQrtDl7aGFp84tpd6+IjgM9QVAlBMs9sAtrUPZc=";
        }
      }/MacOS-Tahoe-Cursor";
      installPhase = # sh
        ''
          runHook preInstall
          mkdir -p $out/share/icons/macos26
          cp -r . $out/share/icons/macos26
          runHook postInstall
        '';
    }
  );
}

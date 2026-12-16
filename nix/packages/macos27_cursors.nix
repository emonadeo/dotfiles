{ inputs, withSystem, ... }:
{
  flake.packages."x86_64-linux".macos27-cursors = withSystem "x86_64-linux" (
    { pkgs, ... }:
    pkgs.stdenvNoCC.mkDerivation {
      name = "macos27-cursors";
      src = "${inputs.macos27-cursors}/themes/linux/macOS27-GoldenGate";
      installPhase = # sh
        ''
          runHook preInstall
          mkdir -p $out/share/icons/macos27
          cp -r . $out/share/icons/macos27
          runHook postInstall
        '';
    }
  );
}

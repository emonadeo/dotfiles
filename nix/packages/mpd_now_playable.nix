{
  perSystem =
    { pkgs, ... }:
    {
      packages.mpd-now-playable = pkgs.python3Packages.buildPythonApplication rec {
        pname = "mpd-now-playable";
        version = "1.6.1";
        pyproject = true;
        src = pkgs.fetchPypi {
          pname = "mpd_now_playable";
          inherit version;
          hash = "sha256-isAiLbOwt5+nCYWbsMx40PbztnwXIcWh0vWsDNn7ZsQ=";
        };
        build-system = [ pkgs.python3Packages.pdm-backend ];
        dependencies = [
          pkgs.python3Packages.aiocache
          pkgs.python3Packages.boltons
          pkgs.python3Packages.ormsgpack
          pkgs.python3Packages.pydantic
          pkgs.python3Packages.python-mpd2
          pkgs.python3Packages.pytomlpp
          pkgs.python3Packages.rich
          pkgs.python3Packages.xdg-base-dirs
          pkgs.python3Packages.yarl
          pkgs.python3Packages.pyobjc-framework-AVFoundation
          pkgs.python3Packages.pyobjc-framework-MediaPlayer
        ];
        meta = {
          description = "Expose your MPD server as a 'now playable' app on MacOS";
          homepage = "https://git.00dani.me/00dani/mpd-now-playable";
          mainProgram = "mpd-now-playable";
        };
      };
    };
}

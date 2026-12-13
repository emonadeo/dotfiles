{
  inputs,
  moduleWithSystem,
  self,
  ...
}:
{
  flake.nixosConfigurations.ursa = inputs.nixpkgs.lib.nixosSystem {
    modules = [ self.nixosModules.ursa ];
  };

  flake.nixosModules.ursa = moduleWithSystem (
    _perSystem@{
      self',
      system,
      ...
    }:
    _nixos@{
      config,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [
        inputs.nixos-hardware.nixosModules.common-pc-ssd
        inputs.nixos-hardware.nixosModules.common-cpu-amd
        inputs.nixos-hardware.nixosModules.common-gpu-amd
        self.nixosModules.ai
        self.nixosModules.audio
        self.nixosModules.gaming
        self.nixosModules.networking
        self.nixosModules.notifications
        self.nixosModules.shell
        self.nixosModules.terminal
        self.nixosModules.xdg
        self.sharedModules.fonts
        self.sharedModules.nix
        self.sharedModules.time
      ];

      nixpkgs.hostPlatform = "x86_64-linux";

      environment.systemPackages = [
        pkgs.aseprite
        pkgs.audacity
        pkgs.cinny-desktop # Matrix client
        pkgs.croc
        (pkgs.ffmpeg-full.override { withUnfree = true; })
        pkgs.godot
        pkgs.proton-vpn
        pkgs.signal-desktop
        pkgs.teamspeak6-client
        pkgs.telegram-desktop
        pkgs.typst
        pkgs.vesktop
        pkgs.wl-clipboard
        pkgs.zathura
        pkgs.zed-editor
        self'.packages.affinity
        self'.packages.helium
        self'.packages.librewolf
        self'.packages.mpv
        self'.packages.niri
        self'.packages.spotify
        self'.packages.swayimg
      ];

      boot = {
        initrd = {
          availableKernelModules = [
            "nvme"
            "ahci"
            "xhci_pci"
            "thunderbolt"
            "usb_storage"
            "usbhid"
            "sd_mod"
          ];
          kernelModules = [ ];
        };
        kernelModules = [ "kvm-amd" ];
        extraModulePackages = [ ];
        supportedFilesystems = [ "ntfs" ];
        loader = {
          systemd-boot = {
            enable = true;
            # Limit boot configurations to prevent /boot from filling up
            # See <https://github.com/NixOS/nixpkgs/issues/23926>
            configurationLimit = 32;
          };
          efi.canTouchEfiVariables = true;
        };
      };

      fileSystems = {
        "/" = {
          device = "/dev/disk/by-uuid/ed8c4f00-9a90-4b81-82f0-d39c82e44a8e";
          fsType = "btrfs";
        };
        "/boot" = {
          device = "/dev/disk/by-uuid/3260-64E0";
          fsType = "vfat";
          options = [
            "fmask=0022"
            "dmask=0022"
          ];
        };
      };
      swapDevices = [
        { device = "/dev/disk/by-uuid/5f2dd594-5fd5-432a-bdc0-bea2ea38d926"; }
      ];

      i18n = {
        defaultLocale = "en_US.UTF-8";
        inputMethod = {
          enable = true;
          type = "ibus";
        };
      };
      services.xserver.xkb = {
        layout = "de";
        variant = "neo_qwerty";
      };
      console = {
        font = "Lat2-Terminus16";
        useXkbConfig = true; # use xkb.options in tty.
      };
      # HACK: Enable `graphical-desktop` to populate "X11/xorg.conf.d/00-keyboard.conf"
      # so it gets picked up by `systemd-localed` (which niri and uses).
      # See <https://github.com/NixOS/nixpkgs/blob/nixos-26.11/nixos/modules/services/misc/graphical-desktop.nix>
      services.graphical-desktop.enable = true;
      services.speechd.enable = false;

      users = {
        users.${self.lib.user.handle} = {
          # Needs to be set for mpd/pipewire workaround in `nix/nixos/audio.nix`
          uid = 1000;
          isNormalUser = true;
          description = self.lib.user.name;
          extraGroups = [
            "networkmanager"
            "wheel" # Enable `sudo`
          ];
        };
      };

      # Required when using Rust managed by mise, which uses rustup-init
      programs.nix-ld.enable = true;

      # SSD maintenance
      services.fstrim.enable = true;
      services.fwupd.enable = true;

      services.getty.autologinUser = self.lib.user.handle;

      environment = {
        pathsToLink = [
          "/share/applications"
          "/share/swayimg" # Contains swayimg.lua for LSP
          "/share/xdg-desktop-portal"
        ];
      };

      services.tailscale.enable = true;

      programs.ssh.startAgent = true;

      hardware = {
        bluetooth = {
          enable = true;
          powerOnBoot = true;
        };
        keyboard.qmk.enable = true;
        enableRedistributableFirmware = true;
        cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
      };

      # This option defines the first version of NixOS you have installed on this particular machine,
      # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
      #
      # Most users should NEVER change this value after the initial install, for any reason,
      # even if you've upgraded your system to a new NixOS release.
      #
      # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
      # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
      # to actually do that.
      #
      # This value being lower than the current NixOS release does NOT mean your system is
      # out of date, out of support, or vulnerable.
      #
      # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
      # and migrated your data accordingly.
      #
      # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
      system.stateVersion = "25.05"; # Did you read the comment?
    }
  );
}

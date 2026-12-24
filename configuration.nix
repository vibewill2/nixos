
{ config, pkgs, ... }:

let
  # NixOS Unstable - canal oficial
  unstableSrc = builtins.fetchTarball {
    url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.xz";
  };

  unstable = import unstableSrc {
    config = config.nixpkgs.config;
  };

in
{
  imports = [
    ./hardware-configuration.nix
  ];

  # Nix settings
  nix.settings = {
    trusted-users = [ "root" "vibewill" ];

    extra-substituters = [
      "https://noctalia.cachix.org"
    ];

    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  nix.channel.enable = true;

  nix.nixPath = [
    "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
    "nixos-config=/etc/nixos/configuration.nix"
  ];

  # Boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Network
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Timezone & Locale
  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "pt_BR.UTF-8";

  # Keyboard
  services.xserver.xkb = {
    layout = "br";
    variant = "";
  };

  console.keyMap = "br-abnt2";

  # Audio - PipeWire
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # User
  users.users.vibewill = {
    isNormalUser = true;
    description = "vibewill";

    extraGroups = [
      "networkmanager"
      "wheel"
      "libvirtd"
    ];
  };

  # Virtualization
  programs.virt-manager.enable = true;
  virtualisation.libvirtd.enable = true;

  # Browser & Unfree
  programs.firefox.enable = true;
  nixpkgs.config.allowUnfree = true;

  # NH
  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
  };

  # Session / Greeter / Shell
  services.displayManager.noctalia-greeter.enable = true;
  services.displayManager.defaultSession = "umbriel";

  programs.umbriel.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  # GVFS
  services.gvfs.enable = true;

  # System packages
  environment.systemPackages = [
    unstable.luciole

    (pkgs.python3.withPackages (p: [
      p.tomlkit
    ]))

    pkgs.vim
    pkgs.wget
    pkgs.google-chrome
    pkgs.kitty
    pkgs.obs-studio
    pkgs.neovim
    pkgs.gcc
    pkgs.fastfetch
    pkgs.curl
    pkgs.adwaita-icon-theme
    pkgs.hicolor-icon-theme
    pkgs.papirus-icon-theme
  ];

  system.stateVersion = "26.11";
}


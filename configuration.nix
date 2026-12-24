
{ config, pkgs, ... }:

let
  # Luciole - pacote da branch oficial Cachix
  luciole = (builtins.getFlake
    "github:noctalia-dev/luciole/cachix")
    .packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  imports = [
    ./hardware-configuration.nix
  ];

  # NixOS Unstable channel
  nix.channel.enable = true;

  nix.nixPath = [
    "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
  ];

  # Nix settings
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    extra-substituters = [
      "https://noctalia.cachix.org"
    ];

    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  # Boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Network
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Timezone
  time.timeZone = "America/Sao_Paulo";

  # Locale
  i18n.defaultLocale = "pt_BR.UTF-8";

  # Keyboard
  services.xserver.xkb = {
    layout = "br";
    variant = "";
  };

  console.keyMap = "br-abnt2";

  # Audio
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # User
  users.users."vibewill" = {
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

  # Firefox
  programs.firefox.enable = true;

  # Unfree packages
  nixpkgs.config.allowUnfree = true;

  # NH
  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/etc/nixos";
  };

  # Umbriel
  services.displayManager.noctalia-greeter.enable = true;
  services.displayManager.defaultSession = "umbriel";
  programs.umbriel.enable = true;

  # Noctalia Shell
  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  # GVFS
  services.gvfs.enable = true;

  # System packages
  environment.systemPackages = with pkgs; [
    luciole

    (python3.withPackages (p: [
      p.tomlkit
    ]))

    vim
    wget
    umbriel
    noctalia
    noctalia-greeter
    google-chrome
    kitty
    obs-studio
    neovim
    gcc
    fastfetch
    curl
  ];

  system.stateVersion = "26.11";
}


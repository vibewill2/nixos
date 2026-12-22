
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./umbriel.nix
  ];

  # Enable Nix Flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Hostname
  networking.hostName = "nixos";

  # Network
  networking.networkmanager.enable = true;

  # Timezone
  time.timeZone = "America/Sao_Paulo";

  # Language
  i18n.defaultLocale = "pt_BR.UTF-8";


  # Umbriel
  services.displayManager.noctalia-greeter.enable = true;
  services.displayManager.defaultSession = "umbriel";

  programs.umbriel.enable = true;

  # Noctalia Shell
  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  # Luciole File Manager
  programs.luciole.enable = true;

  # GVFS
  services.gvfs.enable = true;

  # Keyboard
  services.xserver.xkb = {
    layout = "br";
    variant = "";
  };

  console.keyMap = "br-abnt2";

  # Printing
  services.printing.enable = true;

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
  users.users.vibewill = {
    isNormalUser = true;
    description = "vibewill";

    extraGroups = [
      "networkmanager"
      "wheel"
      "libvirtd" 
    ];
  };

  # virt-manager
  programs.virt-manager.enable = true;
  virtualisation.libvirtd.enable = true;
  


  # Firefox
  programs.firefox.enable = true;

  # Unfree packages
  nixpkgs.config.allowUnfree = true;
   
  # COMANDO NH
  
    programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/etc/nixos";
    };
  
 
  # System packages
  environment.systemPackages = with pkgs; [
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
  ];

  # NixOS version
  system.stateVersion = "26.11";
}


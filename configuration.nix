
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ]; 
  # Enable Nix Flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  
  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Sao_Paulo";
  
  
 
  # Select internationalisation properties.
  i18n.defaultLocale = "pt_BR.UTF-8";

  
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "br";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "br-abnt2";


  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."vibewill" = {
    isNormalUser = true;
    description = "vibewill";
    extraGroups = [ "networkmanager" "wheel" "libvirtd"   ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };
 
   # virt-manager
  programs.virt-manager.enable = true;
  virtualisation.libvirtd.enable = true;    

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # COMANDO NH
  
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
system.stateVersion = "26.11"; # Did you read the comment?
} 

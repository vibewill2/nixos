
{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [

    # Terminal
    kitty
    fastfetch
    cava
    metasploit
    nmap
    cmatrix
    btop
    fish    
   
    # GNOME
    gnome-boxes
    

    # Navegador
    google-chrome

    # Containers
    podman
    distrobox

    # Multimidia
    obs-studio
    mpvpaper
    mpv
    vlc

    # Editores
    vim
    vscode
    neovim    

    # Desenvolvimento
    nodejs
    nil
    lua 
    ruby
    gcc  
  
    # Jogos
    heroic

    # Downloads
    qbittorrent
    
    # Usb
    mediawriter

  ];
}

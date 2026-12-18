
{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [

    # Terminal
    kitty
    fastfetch
    cava
   
    # GNOME
    gnome-boxes
    nautilus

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

    # Desenvolvimento
    nodejs

    # Jogos
    heroic

    # Downloads
    qbittorrent

  ];
}

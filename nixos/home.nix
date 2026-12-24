{config, self, pkgs, ...}:
{
  home.username = "deive";
  home.homeDirectory = "/home/deive";
  home.stateVersion = "26.11";
  programs.nh = {
    enable = true;
    flake = "/etc/nixos";
  };
  programs.home-manager.enable = true;
  nixpkgs.config.allowUnfree = true;

  home.packages = with pkgs; [
    # Internet
    discord

    # Utils
    wlr-randr
    easyeffects
    mangohud
    helix
    btop
    nwg-look
    gtk-layer-shell
    xrandr
    alacritty
    feh
  
    # Editor
    helix
    nixd
    nil

    # D
    git

    # WM
    xfce4-panel
    xfce4-pulseaudio-plugin
    xfce4-whiskermenu-plugin
    garcon
    xfce4-exo
    libxfce4ui
    libxfce4util
    libxfce4windowing 
    dunst
    swaybg
    fuzzel
    wl-clipboard
    scrot
    picom
    grim
    slurp
  ];
  
}

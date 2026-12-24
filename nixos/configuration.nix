{ config, lib, pkgs, ... }: {

  imports =
    [ 
      ./hardware-configuration.nix
    ];

  # Sys
  boot.kernelPackages = pkgs.linuxPackages_6_18; # Kernel
  boot.zfs.extraPools = [ "zhome" ]; # Home pool
  boot.loader.limine = {
    enable = true;
    efiSupport = true;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  # Network General
  networking = {
    hostName = "ErgoSum"; # Hostname
    hostId = "007f0100"; # For ZFS
    networkmanager.enable = true; # Internet
  };

  # Set time zone
  time.timeZone = "America/Maceio";

  # Locales
  i18n.defaultLocale = "pt_BR.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "pt_BR.UTF-8";
      LC_IDENTIFICATION = "pt_BR.UTF-8";
      LC_MEASUREMENT = "pt_BR.UTF-8";
      LC_MONETARY = "pt_BR.UTF-8";
      LC_NAME = "pt_BR.UTF-8";
      LC_NUMERIC = "pt_BR.UTF-8";
      LC_PAPER = "pt_BR.UTF-8";
      LC_TELEPHONE = "pt_BR.UTF-8";
      LC_TIME = "pt_BR.UTF-8";
  };

  console.useXkbConfig = true;

  # Enable the X11 windowing system.
  programs.xwayland.enable = true;
  services.xserver = {
    enable = true;
    displayManager.startx.enable = true;
    xkb.layout = "br";
  };

  services.xserver.windowManager.i3 = {
    enable = true;
    extraPackages = with pkgs; [ i3status ];
  };

  # Enable sound.
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    wireplumber.enable = true;
    pulse.enable = true;
  };

  users.users.deive = {
    isNormalUser = true;
    extraGroups = [ "wheel" "seat" "video" "rtkit" ]; 
    shell = pkgs.mksh;
    packages = with pkgs; [
     tree
     mksh
    ];
  };

  programs.steam = {
    enable = true;
  };

  programs.labwc.enable = true;

  # environment.systemPackages = with pkgs; [ ];

  nixpkgs.config.allowUnfree = true; # Enable unfree packages
  nix.settings.experimental-features = ["nix-command" "flakes"]; # Enable Flakes.
  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true; 
  };

  services.gvfs.enable = true;

  security.sudo.enable = false;
  security.doas = {
  enable = true;
  extraRules = [{
    users = ["deive"];
    keepEnv = true; 
    persist = true;  
    }];
  };

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.xfconf.enable = true;
  programs.thunar = {
    enable = true;
    plugins = with pkgs; [ thunar-archive-plugin thunar-volman tumbler ];
  };

  system.stateVersion = "26.11"; # Did you read the comment?

}


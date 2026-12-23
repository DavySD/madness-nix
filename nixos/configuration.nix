# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  boot.zfs.extraPools = [ "zhome" ];
  # systemd.services.zfs-mount.enable = false;
  networking.hostId = "007f0100";
  # Use the systemd-boot EFI boot loader.
  boot.loader.limine = {
    enable = true;
    efiSupport = true;
      };
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_6_18;

  networking.hostName = "CogitoErgoSum"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Maceio";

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
  };

  # Configure keymap in X11
  # services.xserver.xkb.layout = "br-abnt2";

  # Enable sound.
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    wireplumber.enable = true;
    pulse.enable = true;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.deive = {
    isNormalUser = true;
    extraGroups = [ "wheel" "seat" "video" "rtkit" ]; # Enable ‘sudo’ for the user.
    shell = pkgs.mksh;
    packages = with pkgs; [
     tree
     mksh
    ];
  };

  environment.systemPackages = with pkgs; [
   gtk-layer-shell
    helix
    xfce4-panel
    xfce4-pulseaudio-plugin
    xfce4-whiskermenu-plugin
    garcon
    xfce4-exo
    libxfce4ui
    libxfce4util
    libxfce4windowing 

    alacritty
    swaybg
    fuzzel
    nwg-look
    grim
    slurp
    wl-clipboard
    
    nixd
    nil

    
    
  ];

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

  # programs.labwc.enable = true;

  programs.xfconf.enable = true;
  programs.thunar = {
    enable = true;
    plugins = with pkgs; [ thunar-archive-plugin thunar-volman tumbler ];
  };

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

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
  system.stateVersion = "26.11"; # Did you read the comment?

}


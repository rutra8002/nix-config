{ config, pkgs, lib, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  hardware.graphics = {
     enable = true;
     enable32Bit = true;
   };
 
  boot.kernelParams = [ "bluetooth.disable_ertm=1" ];
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };


  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Warsaw";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pl_PL.UTF-8";
    LC_IDENTIFICATION = "pl_PL.UTF-8";
    LC_MEASUREMENT = "pl_PL.UTF-8";
    LC_MONETARY = "pl_PL.UTF-8";
    LC_NAME = "pl_PL.UTF-8";
    LC_NUMERIC = "pl_PL.UTF-8";
    LC_PAPER = "pl_PL.UTF-8";
    LC_TELEPHONE = "pl_PL.UTF-8";
    LC_TIME = "pl_PL.UTF-8";
  };

  services.xserver.xkb = {
    layout = "pl";
    variant = "";
  };

  console.keyMap = "pl2";

  users.users."ruter" = {
    isNormalUser = true;
    description = "ruter";
    shell = pkgs.fish;
    extraGroups = [ "networkmanager" "wheel" "vboxusers" ];
    packages = with pkgs; [];
  };

  environment.systemPackages = with pkgs; [
    gparted

    (prismlauncher.override {
      additionalLibs = [
        pkgs.libx11
        pkgs.libxt
        pkgs.libxtst
      ];
    })
  ];

  nixpkgs.config.allowUnfree = true;

  nixpkgs.config.permittedInsecurePackages = [
    "clion-2026.2.4.1"
    "rider-2026.2.4"
  ];

  programs.git.enable = true;
  programs.fish.enable = true;

  services.gnome.gnome-keyring.enable = true;

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  xdg.portal.enable = true;

  programs.steam = {
    enable = true;
    extraPackages = [ pkgs.mangohud ];
  };

  services.playerctld.enable = true;

  programs.nix-ld.enable = true;

  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  nix.settings.auto-optimise-store = true;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  system.stateVersion = "26.05";
}

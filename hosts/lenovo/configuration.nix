{ config, pkgs, inputs, ... }:

{
  imports = [
    ../../common/configuration.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "lenovo";

  zramSwap.enable = true;

  # 1 TB HDD (ext4, label "hdd") mounted at boot, same path udisks2 used.
  fileSystems."/run/media/ruter/hdd" = {
    device = "/dev/disk/by-uuid/1707ad6e-98bd-4f34-86d7-bbc4f09c614b";
    fsType = "ext4";
    options = [ "nofail" "x-systemd.device-timeout=10s" ];
  };

  boot.supportedFilesystems = [ "ntfs" ];
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  security.polkit.enable = true;

  virtualisation.virtualbox.host.enable = true;
  services.udev.packages = [ inputs.self.packages.${pkgs.system}.gowin-eda-education ];

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;
  hardware.nvidia.modesetting.enable = true;
  hardware.nvidia.powerManagement.enable = true;
  hardware.graphics.enable = true;

  boot.initrd.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];
  boot.kernelParams = [
    "nvidia.NVreg_PreserveVideoMemoryAllocations=1"
    "nvidia_drm.modeset=1"
    "nvidia_drm.fbdev=1"
  ];

  programs.noctalia.enable = true;
  services.upower.enable = true;
  services.displayManager.noctalia-greeter.enable = true;
  programs.hyprland.enable = true;
  programs.hyprland.withUWSM = true;


  security.pam.services.greetd.enableGnomeKeyring = true;

  xdg.portal = {
    extraPortals = [ pkgs.xdg-desktop-portal-hyprland pkgs.xdg-desktop-portal-gtk ];
    config.common.default = [ "hyprland" ];
  };

  environment.sessionVariables = {
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
    XDG_SESSION_DESKTOP = "Hyprland";
  };

  systemd.user.settings.Manager = {
    DefaultLimitNOFILE = 524288;
  };

  users.users.ruter.extraGroups = [ "dialout" ];

  # services.sunshine = {
  #   enable = true;
  #   autoStart = true;
  #   capSysAdmin = true;   # needed for Wayland/KMS capture
  #   openFirewall = true;
  #   package = pkgs.sunshine.override { cudaSupport = true; };
  # };
}

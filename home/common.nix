{ pkgs, inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
  ];

  home.username = "ruter";
  home.homeDirectory = "/home/ruter";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  programs.git = {
    enable = true;
    settings.user.name = "ruternix";
    settings.user.email = "arturkummer08@gmail.com";
  };
  
  programs.vscode = {
    enable = true;
  };  

  home.pointerCursor = {
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  gtk = {
    enable = true;

    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
    };

    iconTheme = {
      package = pkgs.papirus-icon-theme;
      name = "Papirus-Dark";
    };
  };

  home.sessionVariables = {
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
    HYPRCURSOR_SIZE = "24";
    MOZ_ENABLE_WAYLAND = "1";
  };

  home.packages = with pkgs; [
    jetbrains.clion
    cmake
    gnumake
    gdb
    ncurses
    ncurses.dev

    jetbrains.rust-rover
    jetbrains.rider
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy
    gcc
    obs-studio
    vesktop
    cutechess
    yazi
    fastfetch
    termius
    obsidian
    brave-origin
    jetbrains.pycharm
    jetbrains.phpstorm
    uv
    nautilus
    nodejs_22
    gimp
    godot_4
    vlc
    libreoffice
    (heroic.override {
      extraPkgs = pkgs': with pkgs'; [ gamescope gamemode ];
    })
    bitwarden-desktop
    mangohud

    python3
    htop
    gimp
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = "org.gnome.Nautilus.desktop";
    };
  };

  programs.opencode = {
    enable = true;
  };

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;

    policies = let
      mkExtensionSettings = builtins.mapAttrs (_: addonId: {
        install_url =
          "https://addons.mozilla.org/firefox/downloads/latest/${addonId}/latest.xpi";
        installation_mode = "force_installed";
      });
    in {
      ExtensionSettings = mkExtensionSettings {
        "uBlock0@raymondhill.net" = "ublock-origin";

        "{446900e4-71c2-419f-a6a7-df9c091e268b}" =
          "bitwarden-password-manager";
      };
    };
  };

  programs.ssh = {
    enable = true;
    settings."*".AddKeysToAgent = "yes";

    matchBlocks = {
      "github.com" = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/id_ed25519";
      };
    };
  };

  services.ssh-agent.enable = true;
}

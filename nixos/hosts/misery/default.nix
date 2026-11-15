{ config, pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/system/core/default.nix
    ../../modules/hardware/nvidia/default.nix
    ../../modules/compositors/niri/default.nix
    ../../modules/gaming/default.nix
  ];

  # --- Display Manager -------------------------------------------------------
  services.displayManager.ly.enable = true;
  services.displayManager.defaultSession = "niri";

  # --- Swap ------------------------------------------------------------------
  zramSwap = {
    enable = true;
    priority = 100;
    algorithm = "lz4";
    memoryPercent = 50;
  };

  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 4096;
    priority = 10;
  }];

  # --- Programs --------------------------------------------------------------
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: [
        pkgs.icu
      ];
    };
  };

  programs.localsend = {
    enable = true;
    openFirewall = true;
  };

  programs.java = {
    enable = true;
    package = pkgs.jdk21_headless;
  };

  virtualisation.docker.enable = true;

  # --- System Packages -------------------------------------------------------
  environment.systemPackages = with pkgs; with kdePackages; [
    pulseaudio
    cmatrix

    gcc
    clang
    gnumake
    clang-tools
    nodejs

    maven
    postgresql
    jdk21_headless
    jdt-language-server
    jetbrains.idea
    lombok

    gh
    tmux
    neovim
    ripgrep
    lazygit
    kitty
    hurl
    jq

    spotify
    discord
    inkscape
    kdenlive
    obs-studio
    libreoffice
    showtime
    gapless
    papers
    loupe
    vlc

    inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  # --- User Account ----------------------------------------------------------
  users.users.loser = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
      "input"
      "gamemode"
      "docker"
    ];
  };
}

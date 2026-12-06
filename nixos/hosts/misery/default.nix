{ config, pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/system/core/default.nix
    ../../modules/hardware/nvidia/default.nix
    ../../modules/compositors/niri/default.nix
    ../../modules/gaming/default.nix
  ];

  # --- Kernel ----------------------------------------------------------------
  # kernelPackages = pkgs.linuxPackages_xanmod_latest;
  boot.kernelPackages = pkgs.linuxPackages_zen;

  # --- Display Manager -------------------------------------------------------
  services.displayManager.ly.enable = true;
  services.displayManager.defaultSession = "niri";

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

    lombok
    jdk21_headless
    jdt-language-server
    jetbrains.idea

    postgresql
    mariadb

    # insomnia
    # postman
    bruno

    gh
    tmux
    neovim
    ripgrep
    lazygit
    zenity
    kitty
    hurl

    brave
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

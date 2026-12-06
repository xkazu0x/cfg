{ config, pkgs, lib, inputs, ... }:

{
  # --- Boot ------------------------------------------------------------------
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
      };
      efi.canTouchEfiVariables = true;
    };
  };

  # --- Network ---------------------------------------------------------------
  networking = {
    networkmanager.enable = true;
    firewall.enable = true;
  };

  # --- SSH Daemon ------------------------------------------------------------
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = true;
      PermitRootLogin = "no";
    };
  };

# --- Time & Locale ---------------------------------------------------------
  time.timeZone = "America/Sao_Paulo";
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS        = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT    = "en_US.UTF-8";
      LC_MONETARY       = "en_US.UTF-8";
      LC_NAME           = "en_US.UTF-8";
      LC_NUMERIC        = "en_US.UTF-8";
      LC_PAPER          = "en_US.UTF-8";
      LC_TELEPHONE      = "en_US.UTF-8";
      LC_TIME           = "en_US.UTF-8";
    };
  };

  # --- Audio -----------------------------------------------------------------
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  # --- Nix Settings ----------------------------------------------------------
  nixpkgs.config.allowUnfree = true;

  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      trusted-users = [ "root" "@wheel" ];
      warn-dirty = false;
      max-jobs = 2;
      cores = 0;
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };

    optimise.automatic = true;
  };

  # --- Memory ----------------------------------------------------------------
  zramSwap = {
    enable = true;
    algorithm = "lz4";
    memoryPercent = 50;
    priority = 100;
  };

  systemd.services.nix-daemon.serviceConfig.MemoryHigh = "70%";

  # --- Fonts -----------------------------------------------------------------
  fonts.packages = with pkgs; [ iosevka nerd-fonts.iosevka ];

  # --- Core Packages ---------------------------------------------------------
  environment.systemPackages = with pkgs; [
    jq
    vim
    git
    curl
    wget
    htop
    btop
    tree
    unzip
    fastfetch
  ];

  # --- Firmware Update Daemon ------------------------------------------------
  # services.fwupd.enable = true;

  # --- System State Version --------------------------------------------------
  system.stateVersion = "26.05";
}

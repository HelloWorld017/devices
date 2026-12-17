{ pkgs, latestPkgs, config, inputs, ... }:
{
  imports = [
    inputs.keeless.nixosModules.default
  ];

  constants.device = "shigureui";

  boot.kernelPackages = latestPkgs.linuxPackages_latest;
  boot.supportedFilesystems = [ "ntfs" ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.networkmanager = {
    enable = true;

    # Do not pass DNS config to resolved
    /* dns = lib.mkForce "none";
    settings.main."systemd-resolved" = false; */
  };

  networking.nameservers = [
    "9.9.9.9#dns.quad9.net"
    "1.1.1.1#one.one.one.one"
  ];

  /* services.resolved = {
    enable = true;

    dnssec = "true";
    dnsovertls = "true";
  }; */

  programs.captive-browser = {
    enable = true;
    interface = "wlo1";
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
    ];
  };

  hardware.bluetooth = {
    enable = true;
  };

  hardware.enableRedistributableFirmware = true;

  time.timeZone = "Asia/Seoul";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocales = [ "ja_JP.UTF-8/UTF-8" ];
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ko_KR.UTF-8";
    LC_IDENTIFICATION = "ko_KR.UTF-8";
    LC_MEASUREMENT = "ko_KR.UTF-8";
    LC_MONETARY = "ko_KR.UTF-8";
    LC_NAME = "ko_KR.UTF-8";
    LC_NUMERIC = "ko_KR.UTF-8";
    LC_PAPER = "ko_KR.UTF-8";
    LC_TELEPHONE = "ko_KR.UTF-8";
    LC_TIME = "ko_KR.UTF-8";
  };

  programs.noisetorch.enable = true;
  programs.steam.enable = true;
  services.blueman.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.gvfs.enable = true;
  services.keeless-passkey.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  services.tailscale = {
    enable = true;
    useRoutingFeatures = "client";
  };
  services.udev.extraRules = ''
    # Rule for mediatek
    SUBSYSTEM=="usb", ATTR{idVendor}=="0e8d", MODE="0666", ENV{ID_MM_DEVICE_IGNORE}="1"
  '';
  services.upower.enable = true;

  users.users.${config.constants.user} = {
    extraGroups = [
      # "dialout"
      "audio"
      "docker"
      "networkmanager"
      "wheel"
    ];
  };

  home.wayland.windowManager.hyprland.settings = {
    device = [
      {
        name = "asup1208:00-093a:3011-touchpad";
        natural_scroll = true;
      }
    ];
  };

  home.defaultApplications = let
    browser = [ "firefox.desktop" ];
    imageViewer = [ "org.gnome.Loupe.desktop" ];
  in {
    "application/pdf" = browser;
    "image/svg+xml" = browser;
    "image/jpeg" = imageViewer;
  };

  home.programs.anyrun.config.width = { fraction = 0.45; };

  pkgs.shell = {
    wallpaper.directory = "${config.home.path}/wallpapers";
    midnightway.system.gpuCard = null;
  };

  system.stateVersion = "25.05";
}

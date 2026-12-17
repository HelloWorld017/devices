{ pkgs, latestPkgs, config, self, ... }:
{
  imports = [ (self.lib.private "ajisai-network.nix") ];

  constants.device = "ajisai";

  boot.kernelPackages = latestPkgs.linuxPackages_latest;

  # TODO(nixpkgs/linuxPackages_latest): Fix when nginx2root kernel vuln is resolved
  boot.blacklistedKernelModules = [ "sctp" ];
  boot.extraModprobeConfig = ''
    install sctp ${pkgs.coreutils}/bin/false
  '';

  boot.loader.efi = {
    canTouchEfiVariables = false;
    efiSysMountPoint = "/boot/efi";
  };

  boot.loader.grub = {
    enable = true;
    efiSupport = true;

    # ConoHa VPS does not support UEFI!
    device = "/dev/vda";
    efiInstallAsRemovable = true;
  };

  networking.useNetworkd = true;

  time.timeZone = "Asia/Seoul";
  i18n.defaultLocale = "en_US.UTF-8";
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

  users.users.${config.constants.user} = {
    extraGroups = [
      "wheel"
    ];
  };

  system.stateVersion = "24.11";
}

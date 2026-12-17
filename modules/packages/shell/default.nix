{ pkgs, ... }:
{
  imports = [
    ./clipboard.nix
    ./crystaldock.nix
    ./greetd.nix
    ./hyprcursor.nix
    ./hypridle.nix
    ./hyprland.nix
    ./hyprlock.nix
    ./hyprshell.nix
    ./hyprpaper.nix
    ./keybinds.nix
    ./midnightway.nix
    ./plymouth.nix
    ./screenshot.nix
    ./swayosd.nix
    ./themes.nix
  ];

  config = {
    home.packages = with pkgs; [
      nautilus
      quickshell
    ];

    environment.sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };

    programs.nautilus-open-any-terminal = {
      enable = true;
      terminal = "ghostty";
    };
  };
}

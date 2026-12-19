{ pkgs, ... }: {
  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "custom";
  };

  home.dconf.settings = {
    "com/github/stunkymonkey/nautilus-open-any-terminal" = {
      custom-local-command = "open-ghostty %s";
      use-generic-terminal-name = true;
    };
  };

  home.packages = [ pkgs.nautilus ];
}

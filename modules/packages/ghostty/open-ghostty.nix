{ pkgs, ... }: let
  tmuxNew = pkgs.writeShellApplication {
    name = "tmux-new";
    runtimeInputs = [ pkgs.tmux ];
    text = ''
      cd -- "''${1:-.}"
      unset TMUX TMUX_PANE

      n=0
      while tmux has-session -t "=$n" 2>/dev/null; do
        n=$((n + 1))
      done

      exec tmux new-session -s "$n" -c "$PWD"
    '';
  };

  openGhostty = pkgs.writeShellApplication {
    name = "open-ghostty";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.ghostty
      pkgs.glib
      pkgs.gnused
      pkgs.tmux
    ];

    text = ''
      cd -- "''${1:-.}"
      unset TMUX TMUX_PANE

      while read -r _ pid session; do
        surface=$(sed -zn 's/^GHOSTTY_SURFACE_ID=//p' \
          "/proc/$pid/environ" 2>/dev/null | tr -d '\0') || continue

        [[ -n "$surface" ]] || continue

        tmux new-window -t "$session:" -c "$PWD"

        gdbus call --session \
          --dest com.mitchellh.ghostty \
          --object-path /com/mitchellh/ghostty \
          --method org.gtk.Actions.Activate \
          present-surface "[<uint64 $surface>]" "{}"

        exit
      done < <(
        tmux list-clients -F \
          '#{client_activity} #{client_pid} #{session_id}' \
          2>/dev/null | sort -nr
      )

      exec ghostty +new-window --working-directory="$PWD"
    '';
  };
in {
  home.packages = [
    openGhostty
    tmuxNew
  ];
}

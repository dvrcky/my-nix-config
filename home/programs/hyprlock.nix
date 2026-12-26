{ pkgs, ... }:

let
  # Style-7 by MrVivekRajan (GPL-3.0), pinned along with its wallpaper and fonts.
  styles = pkgs.fetchFromGitHub {
    owner = "MrVivekRajan";
    repo = "Hyprlock-Styles";
    rev = "aa2e5d4c7b1544158e94beddb9d37a713071f3e3";
    hash = "sha256-BCf34JqAp2LSPn+fsPcgBq//uUdQkVSMCC6B+vXIh7Q=";
  };
  loginctl = "${pkgs.systemd}/bin/loginctl";
  niri = "${pkgs.niri}/bin/niri";
  songDetail = pkgs.writeShellScript "hyprlock-song-detail" ''
    ${pkgs.playerctl}/bin/playerctl metadata \
      --format '{{markup_escape(title)}} - {{markup_escape(artist)}}' 2>/dev/null || true
  '';
in
{
  fonts.fontconfig.enable = true;
  home.file.".local/share/fonts/hyprlock-style-7".source = "${styles}/Style-7/Fonts";

  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
      };

      background = [
        {
          monitor = "";
          path = "${styles}/Style-7/hyprlock.png";
          blur_passes = 0;
          contrast = 0.8916;
          brightness = 0.8172;
          vibrancy = 0.1696;
          vibrancy_darkness = 0.0;
        }
      ];

      label = [
        {
          monitor = "";
          text = "cmd[update:1000] ${pkgs.coreutils}/bin/date +%I";
          color = "rgba(255, 255, 255, 1)";
          font_size = 125;
          font_family = "Stretch Pro";
          position = "-80, 190";
          halign = "center";
          valign = "center";
        }
        {
          monitor = "";
          text = "cmd[update:1000] ${pkgs.coreutils}/bin/date +%M";
          color = "rgba(147, 196, 255, 1)";
          font_size = 125;
          font_family = "Stretch Pro";
          position = "0, 70";
          halign = "center";
          valign = "center";
        }
        {
          monitor = "";
          text = "cmd[update:1000] ${pkgs.coreutils}/bin/date '+%d %B, %a.'";
          color = "rgba(255, 255, 255, 1)";
          font_size = 22;
          font_family = "Suisse Int'l Mono";
          position = "20, -8";
          halign = "center";
          valign = "center";
        }
        {
          monitor = "";
          text = "$USER";
          color = "rgba(216, 222, 233, 0.80)";
          font_size = 22;
          font_family = "SF Pro Display Bold";
          position = "0, -220";
          halign = "center";
          valign = "center";
        }
        {
          monitor = "";
          text = "cmd[update:1000] ${songDetail}";
          color = "rgba(147, 196, 255, 1)";
          font_size = 18;
          font_family = "JetBrainsMono Nerd Font";
          position = "0, 20";
          halign = "center";
          valign = "bottom";
        }
      ];

      input-field = [
        {
          monitor = "";
          size = "300, 60";
          outline_thickness = 2;
          dots_size = 0.2;
          dots_spacing = 0.2;
          dots_center = true;
          outer_color = "rgba(0, 0, 0, 0)";
          inner_color = "rgba(255, 255, 255, 0.1)";
          font_color = "rgb(200, 200, 200)";
          fade_on_empty = false;
          font_family = "SF Pro Display Bold";
          placeholder_text = "<i>Enter Pass</i>";
          hide_input = false;
          position = "0, -290";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };

  services.hypridle = {
    enable = true;
    systemdTarget = "graphical-session.target";
    settings = {
      general = {
        lock_cmd = "${pkgs.procps}/bin/pgrep -u $UID -x hyprlock || ${pkgs.hyprlock}/bin/hyprlock";
        before_sleep_cmd = "${loginctl} lock-session";
        after_sleep_cmd = "${niri} msg action power-on-monitors";
        # Niri does not provide Hyprland's lock-notify protocol (mode 3).
        inhibit_sleep = 1;
      };
      listener = [
        {
          timeout = 300;
          on-timeout = "${loginctl} lock-session";
        }
        {
          timeout = 600;
          on-timeout = "${niri} msg action power-off-monitors";
          on-resume = "${niri} msg action power-on-monitors";
        }
      ];
    };
  };
}

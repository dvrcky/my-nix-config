{ config, pkgs, ... }:

let
  dmsLockPolicy = builtins.toJSON {
    acLockTimeout = 300;
    batteryLockTimeout = 300;
    acMonitorTimeout = 600;
    batteryMonitorTimeout = 600;
    lockBeforeSuspend = true;
    loginctlLockIntegration = true;
  };
in
{
  programs.niri = {
    enable = true;
    package = pkgs.niri;
  };
  programs.dux-shell.enable = true;

  services.displayManager = {
    defaultSession = "niri";
    dux-greeter = {
      enable = true;
      compositor.name = "niri";
      configHome = config.users.users.dvrcky.home;
    };
  };

  systemd.user.services.dms.environment = {
    DMS_POLICY_LOCK_SETTINGS = dmsLockPolicy;
    # VAAPI frame export fails on this GPU (vaExportSurfaceHandle), so let
    # QtMultimedia use software decoding for lock screen video.
    QT_FFMPEG_DECODING_HW_DEVICE_TYPES = "";
  };

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
    EDITOR = "nvim";
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
    ];
    config.niri = {
      default = [
        "gnome"
        "gtk"
      ];
      "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
      "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
    };
  };

  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;
}

{ pkgs, inputs, ... }:

let
  tgWsProxy = inputs.tg-ws-proxy.packages.${pkgs.stdenv.hostPlatform.system}.tg-ws-proxy;
in
{
  home.packages = [ tgWsProxy ];

  systemd.user.services.tg-ws-proxy = {
    Unit = {
      Description = "Telegram Desktop WebSocket Bridge Proxy";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
      ConditionEnvironment = "WAYLAND_DISPLAY";
    };
    Service = {
      ExecStart = "${tgWsProxy}/bin/tg-ws-proxy-tray-linux";
      Restart = "on-failure";
      RestartSec = 5;
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}

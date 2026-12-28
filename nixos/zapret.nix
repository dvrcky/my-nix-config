{ config, pkgs, ... }:

let
  userHome = config.users.users.dvrcky.home;
  zapretDir = "${userHome}/zapret-discord-youtube-linux";
in
{
  systemd.services.zapret-discord-youtube = {
    description = "zapret-discord-youtube";
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    path = with pkgs; [
      bash
      coreutils
      findutils
      git
      gnugrep
      gnused
      nftables
      procps
      sudo
    ];
    serviceConfig = {
      Type = "simple";
      WorkingDirectory = zapretDir;
      ExecStart = "${pkgs.bash}/bin/bash ${zapretDir}/main_script.sh -nointeractive";
      ExecStop = "${pkgs.bash}/bin/bash ${zapretDir}/stop_and_clean_nft.sh";
      Restart = "on-failure";
      RestartSec = 5;
    };
  };
}

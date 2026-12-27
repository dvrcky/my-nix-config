{ pkgs, ... }:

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
      WorkingDirectory = "/home/dvrcky/zapret-discord-youtube-linux";
      ExecStart = "${pkgs.bash}/bin/bash /home/dvrcky/zapret-discord-youtube-linux/main_script.sh -nointeractive";
      ExecStop = "${pkgs.bash}/bin/bash /home/dvrcky/zapret-discord-youtube-linux/stop_and_clean_nft.sh";
      Restart = "on-failure";
      RestartSec = 5;
    };
  };
}

{ pkgs, ... }:

{
  users.users.dvrcky = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "input"
      "kvm"
      "networkmanager"
      "video"
    ];
  };

  programs.zsh.enable = true;
}

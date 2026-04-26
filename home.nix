{ config, pkgs, ... }: {

  home.username = "wburn";
  home.homeDirectory = "/home/wburn";
  home.stateVersion = "24.11";

  programs.bat = {
    enable = true;
    config = {
      theme = "Dracula";
    };
  };

}

{ config, pkgs, ... }: {

  home.username = "wburn";
  home.homeDirectory = "/home/wburn";
  home.stateVersion = "25.05";

  home.packages = with pkgs; [
    ghostty.terminfo
  ];

  programs.zsh = {
    enable = true;
  };

  programs.bat = {
    enable = true;
    config = {
      theme = "Dracula";
    };
  };

  programs.starship = {
    enable = true;
  };
}

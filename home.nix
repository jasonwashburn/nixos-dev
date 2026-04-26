{
  config,
  lib,
  pkgs,
  ...
}:
{

  home.username = "wburn";
  home.homeDirectory = "/home/wburn";
  home.stateVersion = "25.05";
  home.sessionVariables = {
    EDITOR = "nvim";
  };

  home.packages = with pkgs; [
    ghostty.terminfo
    ripgrep
    fd
    git
    lazygit
    gcc
    curl
    tree-sitter
    unstable.neovim
  ];

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    oh-my-zsh = {
      # "ohMyZsh" without Home Manager
      enable = true;
      plugins = [
        "git"
        "docker"
        "terraform"
      ];
    };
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

  home.activation.installLazyVim = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -f "$HOME/.config/nvim/init.lua" ]; then
      $DRY_RUN_CMD ${pkgs.git}/bin/git clone \
        https://github.com/LazyVim/starter \
        $HOME/.config/nvim-starter
      $DRY_RUN_CMD cp -r $HOME/.config/nvim-starter/. $HOME/.config/nvim/
      $DRY_RUN_CMD rm -rf $HOME/.config/nvim-starter
      $DRY_RUN_CMD rm -rf $HOME/.config/nvim/.git
    fi
  '';

  xdg.configFile."nvim/lua/plugins" = {
    source =
      builtins.fetchGit {
        url = "https://github.com/jasonwashburn/dotfiles";
        ref = "main";
        rev = "25c09365d656c91c685535cc9046d2f30934e76a";
      }
      + "/dot_config/nvim/lua/plugins";
    recursive = true;
  };
}

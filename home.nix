{
  config,
  lib,
  pkgs,
  ...
}:
{

  home = {
    username = "wburn";
    homeDirectory = "/home/wburn";
    stateVersion = "25.11";
    sessionVariables = {
      EDITOR = "nvim";
    };

    packages = with pkgs; [
      curl
      fd
      gcc
      ghostty.terminfo
      git
      k9s
      lazygit
      ripgrep
      tree-sitter
      unstable.neovim
    ];

  };

  programs = {
    fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    lsd = {
      enable = true;
      enableZshIntegration = true;
    };

    opencode = {
      enable = true;
      settings = {
        theme = "dracula";
      };
    };

    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };

    zsh = {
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
      shellAliases = {
        cat = "bat";
        k = "kubectl";
        lg = "lazygit";
        ll = lib.mkForce "lsd -lag";
        ls = lib.mkForce "lsd";
        rcat = "bat -p --pager=Never";
        tree = "lsd --tree";
        vi = "nvim";
      };
    };

    bat = {
      enable = true;
      config = {
        theme = "Dracula";
      };
    };

    starship = {
      enable = true;
    };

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

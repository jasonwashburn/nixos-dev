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
    sessionPath = [
      "$HOME/.local/bin"
    ];

    # Needed until npm/npmrc support is added in home-manager
    file.".npmrc".text = ''
      min-release-age=7
    '';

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
      unstable.nodejs
      (pkgs.stdenv.mkDerivation {
        pname = "worktrunk";
        version = "0.46.1";
        src = pkgs.fetchurl {
          url = "https://github.com/max-sixty/worktrunk/releases/download/v0.46.1/worktrunk-aarch64-unknown-linux-musl.tar.xz";
          hash = "sha256-GzboahU4kXaSbQ5m8PNclrgOz9CZuHHrvoGGTR2pjSM=";
        };
        sourceRoot = ".";
        installPhase = ''
          mkdir -p $out/bin
          cp worktrunk-aarch64-unknown-linux-musl/wt $out/bin/wt
        '';
      })
    ];

  };

  programs = {
    fzf = {
      enable = true;
      enableZshIntegration = true;
    };
    gh = {
      enable = true;
      gitCredentialHelper = {
        enable = true;
      };
    };

    go = {
      enable = true;
      telemetry = {
        mode = "off";
      };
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

    uv = {
      enable = true;
      settings = {
        exclude-newer = "7 days";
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
      initContent = ''
        bindkey -v '^?' backward-delete-char
        eval "$(wt config shell init)"
      '';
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

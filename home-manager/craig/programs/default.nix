{
  lib,
  pkgs,
  ...
}: {
  home = {
    packages = with pkgs; [
      nixfmt-rfc-style
      
      # archives
      zip
      unzip
      p7zip

      # utils
      ripgrep
      htop

      # misc
      libnotify
      xdg-utils
      graphviz

      # IDE
      vscode

      # Dev
      nodejs
      binutils
      coreutils

      # ZSH stuff
      zsh-powerlevel10k
      meslo-lgs-nf
    ];

    #file = {
    #  ".p10k.zsh".text = builtins.readFile ./config-files/p10k.zsh;
    #};
  };

  programs = {
    home-manager.enable = true;
    btop.enable = true; # replacement of htop/nmon
    jq.enable = true; # A lightweight and flexible command-line JSON processor
  };

  programs.vscode = {
    enable = true;
    profiles.default = {
      userSettings = {
        # Example: Nix-specific settings, notice the quoting for keys with dots
        "[nix]"."editor.tabSize" = 2;
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nixd";
        "nix.formatterPath" = "nixfmt";
        "security.workspace.trust.untrustedFiles" = "open";

        # Terminal customization
        "terminal.integrated.fontFamily" = "'MesloLGS NF'";
        "terminal.integrated.fontLigatures.enabled" = true;
        "workbench.colorTheme" = "Solarized Dark";
      };
      extensions = with pkgs.vscode-extensions; [
        eamodio.gitlens
        jnoortheen.nix-ide
        ms-python.black-formatter
        ms-python.debugpy
        ms-python.flake8
        ms-python.isort
        ms-python.python
        ms-python.vscode-pylance
        ms-vscode.hexeditor
      ];
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
  };

  programs.tmux = {
    enable = true;
    clock24 = true;
    keyMode = "vi";
    extraConfig = "mouse on";
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
  
  programs.git = {
    enable = true;
    settings.user = {
      name = "Craig";
      email = "boardmanzuz+git@gmail.com";
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    
    plugins = [
      {
        name = "zsh-powerlevel10k";
        src = "${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/";
        file = "powerlevel10k.zsh-theme";
      }
      {
        name = "powerlevel10k-config";
        src = ../config-files;
        file = "p10k.zsh";
      }
    ];

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "sudo"
        "command-not-found"
        "direnv"
      ];
      extraConfig = ''
        zstyle :omz:plugins:ssh-agent quiet yes
        zstyle :omz:plugins:ssh-agent lazy yes
      '';
    };

    shellAliases = {
      ll = "ls -l";
      update = "sudo nixos-rebuild switch";
    };
    history.size = 10000;
  };

  services = {
    # ...
  };
}
{
  lib,
  pkgs,
  ...
}:
{

  imports = [
    ./git.nix
    ./hyprland.nix # Hyprland window manager setup
    ./ssh.nix # Craig's ssh setup
    ./vscode.nix # vscode configuration
  ];

  home = {
    packages = with pkgs; [
      # nix specific
      nixd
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

      # Gaming
      steam

      # ZSH stuff
      zsh-powerlevel10k
      meslo-lgs-nf
    ];
  };

  programs = {
    home-manager.enable = true;
    btop.enable = true; # replacement of htop/nmon
    jq.enable = true; # A lightweight and flexible command-line JSON processor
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

  programs.zsh = {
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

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
    ./zsh.nix # zsh configuration
  ];

  home = {
    packages = with pkgs; [
      # nix specific
      nixd
      nixfmt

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
      fzf
      zsh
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

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  services = {
    # ...
  };
}

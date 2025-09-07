{
  lib,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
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

    nodejs
    nodePackages.npm
    nodePackages.pnpm
  ];

  programs = {
    home-manager.enable = true;
    
    tmux = {
      enable = true;
      clock24 = true;
      keyMode = "vi";
      extraConfig = "mouse on";
    };

    btop.enable = true; # replacement of htop/nmon
    jq.enable = true; # A lightweight and flexible command-line JSON processor
    ssh.enable = true;
  };

    # Enable home-manager and git

  programs.git = {
    enable = true;
    userName = "Craig";
    userEmail = "boardmanzuz+git@gmail.com";
  };

  programs.zsh = {
    enable = true;
    enableCompletions = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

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
{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:
{

  imports = [
    #./hyprland.nix
  ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment = with pkgs; {
    systemPackages = [
      wl-clipboard
      git
      vim
      wget
    ];

    pathsToLink = [ "/share/zsh" ];
  };

  # Program to install for the whole system
  programs = {

    firefox.enable = true;
    zsh.enable = true;

    neovim = {
      enable = true;
      defaultEditor = true;
    };
  };
}

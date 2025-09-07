{ config, lib, pkgs, modulesPath, ... }: {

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
    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # mtr.enable = true;
    # gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };

    firefox = {
      enable = true;
    };

    steam = {
      enable = true;
      remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
      dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
      localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
    };

    neovim = {
      enable = true;
      defaultEditor = true;
    };

    zsh = {
      enable = true;
    };
  };
}

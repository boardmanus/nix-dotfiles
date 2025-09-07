# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Set your time zone.
  time.timeZone = "Pacific/Auckland";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_GB.UTF-8";

  #i18n.extraLocaleSettings = {
  #  LC_ADDRESS = "en_NZ.UTF-8";
  #  LC_IDENTIFICATION = "en_NZ.UTF-8";
  #  LC_MEASUREMENT = "en_NZ.UTF-8";
  #  LC_MONETARY = "en_NZ.UTF-8";
  #  LC_NAME = "en_NZ.UTF-8";
  #  LC_NUMERIC = "en_NZ.UTF-8";
  #  LC_PAPER = "en_NZ.UTF-8";
  #  LC_TELEPHONE = "en_NZ.UTF-8";
  #  LC_TIME = "en_NZ.UTF-8";
  #};
  
  # Configure console keymap
  console.keyMap = "uk";

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Allow real-time
  security.rtkit.enable = true;

  # Enable the Flakes feature and the accompanying new nix command-line tool
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    #  wget
    wl-clipboard
    git
    vim
    wget
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}

# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{
  inputs,
  outputs,
  lib,
  config,
  ...
}:
{
  # You can import other NixOS modules here
  imports = [
    ./hyprland.nix # Common system hyprland setup

    # Import home-manager's NixOS module
    inputs.home-manager.nixosModules.home-manager
  ];

  nix =
    let
      flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
    in
    {
      settings = {
        # Enable flakes and new 'nix' command
        experimental-features = "nix-command flakes";
        # Opinionated: disable global registry
        flake-registry = "";
        # Workaround for https://github.com/NixOS/nix/issues/9574
        nix-path = config.nix.nixPath;
      };
      # Opinionated: disable channels
      channel.enable = false;

      # Opinionated: make flake registry and nix path match flake inputs
      registry = lib.mapAttrs (_: flake: { inherit flake; }) flakeInputs;
      nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
    };

  home-manager = {
    extraSpecialArgs = { inherit inputs outputs; };
    #useGlobalPkgs = true;
    #useUserPackages = true;
    users = {
      # Import your home-manager configuration
      craig = import ../../users/craig;
    };
  };

  # This machine is in NZ
  time.timeZone = "Pacific/Auckland";

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "25.05";
}

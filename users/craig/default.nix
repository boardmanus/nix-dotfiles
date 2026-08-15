# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  # You can import other home-manager modules here
  imports = [
    ../common # Common user setup
    ./programs # Programs and their settings
    ./services # User specific services
  ];

  home = {
    username = "craig";
    homeDirectory = "/home/craig";
  };
}

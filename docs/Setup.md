# NixOs

Somethings to do when setting up.

## Channels

Add home-manager to allow configuration of dotfiles etc

    sudo nix-channel --add https://github.com/nix-community/home-manager/archive/release-25.05.tar.gz home-manager
    sudo nix-channel --update

Edit (configuration.nix)[/etc/nixos/configuration.nix] to include home-manager:

```nix
imports = [ <home-manager/nixos> ];
```

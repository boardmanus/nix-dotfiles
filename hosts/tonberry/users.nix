{ lib, pkgs, ... }:
{

  # Users to configure for Tonberry
  users =
    let
      user = "craig";
    in
    {
      defaultUserShell = pkgs.zsh;
      users = {
        ${user} = {
          # You can set an initial password for your user.
          # If you do, you can skip setting a root password by passing '--no-root-passwd' to nixos-install.
          # Be sure to change it (using passwd) after rebooting!
          initialPassword = "n3wGuy_";
          isNormalUser = true;
          openssh.authorizedKeys.keys = lib.splitString "\n" (
            builtins.readFile ../../users/${user}/config-files/ssh.pub
          );
          extraGroups = [
            "networkmanager"
            "wheel"
            "docker"
          ];
        };
      };

    };
}

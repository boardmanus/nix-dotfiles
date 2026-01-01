{ pkgs, lib, ... }: {

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    matchBlocks = {
      "*" = {
        forwardAgent = true;
        addKeysToAgent = "yes";
        };
    };
  };
}

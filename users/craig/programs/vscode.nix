{ pkgs, lib, ... }:
{
  programs.vscode = {
    enable = true;
    profiles.default = {
      userSettings = {
        # Example: Nix-specific settings, notice the quoting for keys with dots
        "[nix]"."editor.tabSize" = 2;
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nixd";
        "nix.formatterPath" = "nixfmt";
        "security.workspace.trust.untrustedFiles" = "open";

        # Terminal customization
        "terminal.integrated.fontFamily" = "'MesloLGS NF'";
        "terminal.integrated.fontLigatures.enabled" = true;
        "terminal.integrated.scrollback" = 100000;
        "workbench.colorTheme" = "Solarized Dark";
      };
      extensions = with pkgs.vscode-extensions; [
        eamodio.gitlens
        jnoortheen.nix-ide
        ms-python.black-formatter
        ms-python.debugpy
        ms-python.flake8
        ms-python.isort
        ms-python.python
        ms-python.vscode-pylance
        ms-vscode.hexeditor
      ];
    };
  };
}

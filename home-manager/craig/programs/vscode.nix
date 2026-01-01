{ pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    (vscode-with-extensions.override {
      vscode = vscode.override {
        commandLineArgs = "--enable-features=UseOzonePlatform --ozone-platform=wayland";
      };
      vscodeExtensions =
        (with vscode-extensions; [
          eamodio.gitlens
          jnoortheen.nix-ide
          ms-python.black-formatter
          ms-python.debugpy
          ms-python.flake8
          ms-python.isort
          ms-python.python
          ms-python.vscode-pylance
          ms-vscode.hexeditor
        ])
        ++ (with vscode-marketplace; [

        ]);
    })
    nixd # Dependency for nix-ide
  ];
}

{
  pkgs,
  ...
}:

{
  imports = [
    ./shell
    ./direnv.nix
    ./fontconfig
    ./firefox
    ./ghostty.nix
    ./ibus.nix
    ./vscode.nix
    ./git.nix
    ./helix.nix
  ];

  hjem.users.panic = {
    packages = with pkgs; [
      # app
      android-studio
      celluloid
      fractal
      gnome-extension-manager
      planify
      qq
      resources
      rufin

      # cmd
      go-musicfox
    ];
  };
}

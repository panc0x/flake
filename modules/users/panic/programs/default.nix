{
  pkgs,
  ...
}:

{
  imports = [
    ./shell
    ./developments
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
      celluloid
      fractal
      gnome-extension-manager
      qq
      resources
      rufin

      # cmd
      fastfetch
      go-musicfox
    ];
  };
}

{
  pkgs,
  ...
}:

{

  programs.fish.enable = true;
  users.users.panic.shell = pkgs.fish;

  hjem.users.panic.rum.programs.fish = {
    enable = true;

    earlyConfigFiles = {
      go = ''
        set -x GOPATH $XDG_DATA_HOME/go
        set -x PATH $GOPATH/bin $PATH
      '';
      
      rust = ''
        set -x CARGO_HOME $XDG_DATA_HOME/cargo
        set -x PATH $CARGO_HOME/bin $PATH
      '';
    };

    functions = {
      fish_greeting = pkgs.writers.writeFish "fish_greeting.fish" ''
        function fish_greeting
          set user $USER

          set greetings \
          "  [EN] Hello, $user!" \
          "  [ZH] 你好，$user！" \

          set greet (random choice $greetings)
          echo $greet
        end
      '';
    };
  };
}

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

      shit = ''
        # gradle
        set -x GRADLE_USER_HOME $XDG_DATA_HOME/gradle

        # ~/.nv
        set -x CUDA_CACHE_PATH "$XDG_CACHE_HOME"/nv

        # ~/.java/.userPrefs
        set -x _JAVA_OPTIONS "-Djava.util.prefs.userRoot=$XDG_CONFIG_HOME/java"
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

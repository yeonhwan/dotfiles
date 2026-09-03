{pkgs,...}:
{
  homebrew = {
      enable = true;
      global.autoUpdate = false; 
      onActivation = {
          # autoUpdate = true; 
          # upgrade = true; 
          cleanup = "zap";
        };

        # App Store
        masApps = {
          Dropover = 1355679052;
          "카카오톡" = 869223134;
        };

        taps = [
          "nikitabobko/tap"
        ];

        brews = [
          "wget"
          "node"
          "nvm"
          "mas"
          "deno"
          "postgresql@17"
          "mysql"
          "docker-compose"
          "colima"
          "fonttools"
          "rbenv"
          "watchman"
          {
            name = "neovim";
            args = [ "HEAD" ];
          }
        ];

        casks = [
          "aerospace"
          "raycast"
          "visual-studio-code"
          "arc"
          "google-chrome"
          "keka"
          "iina"
          "obsidian"
          "karabiner-elements"
          "obs"
          "ghostty"
          "dbeaver-community"
          "discord"
          "docker-desktop"
          "shottr"
          "notion"
          "zulu@17"
          "android-studio"
        ];
    };

}

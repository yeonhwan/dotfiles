{ pkgs, self, username, lib, flox, ... }:
{
  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # flox 바이너리 캐시. 없으면 flox 와 패치된 nix 를 소스에서 빌드한다
  nix.settings.extra-substituters = [ "https://cache.flox.dev" ];
  nix.settings.extra-trusted-public-keys = [
    "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
    "floxhub-1:0QOAlcobcEvq1mqEf4qAYCaWnTTOXpyoRv/PmqfSixM="
  ];
  nix.package = pkgs.nix;

  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  # 26.05 의 statix 는 스냅샷 테스트(empty_list_concat)가 upstream 에서 깨져 있고
  # 캐시에도 없어 소스 빌드로 넘어가 실패한다. 릴리스 올릴 때 아직 필요한지 확인할 것.
  nixpkgs.overlays = [
    (final: prev: {
      statix = prev.statix.overrideAttrs (_: { doCheck = false; });
    })
  ];

  users.users.${username} = {
    name = "${username}";
    home = "/Users/${username}";
  };
  users.users.root.home = lib.mkForce "/var/root";

  # 주 1회 GC (nix-darwin 기본 주기)
  nix.gc = {
    automatic = lib.mkDefault true;
    options = lib.mkDefault "--delete-older-than 7d";
  };

  environment = {
    systemPackages = with pkgs; [
      neovim
      git
      home-manager
      libiconv
      flox.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
    shells = [ pkgs."zsh" ];
    systemPath = [
      "/opt/homebrew/bin"
      "/opt/homebrew/sbin"
      "/opt/homebrew/opt/postgresql@17/bin"
      "$HOME/.bun/bin"
      "$HOME/.local/share/pnpm"
      "$HOME/Library/Android/sdk/emulator"
      "$HOME/Library/Android/sdk/platform-tools"
    ];
    variables = {
      EDITOR = "nvim";
      HOMEBREW_PREFIX = "/opt/homebrew/opt";
      NVM_DIR = "$HOME/nvm";
      PNPM_HOME = "$HOME/.local/share/pnpm";
      JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home";
      ANDROID_HOME="$HOME/Library/Android/sdk";
    };
  };

  # Set Git commit hash for darwin-version.
  system.configurationRevision = self.rev or self.dirtyRev or null;
}

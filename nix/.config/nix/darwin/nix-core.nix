{ pkgs, self, username, lib, neovim-nightly-overlay, ... }:
{
  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # binary cache for neovim-nightly (avoids building nvim from source)
  nix.settings.substituters = [
    "https://cache.nixos.org"
    "https://nix-community.cachix.org"
  ];
  nix.settings.trusted-public-keys = [
    "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
  ];
  nix.package = pkgs.nix;

  # nixpkgs
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  # Add user to the system.
   users.users.${username} = {
     name = "${username}";
     home = "/Users/${username}";
   };
  users.users.root.home = lib.mkForce "/var/root";

  # do garbage collection weekly to keep disk usage low
  nix.gc = {
    automatic = lib.mkDefault true;
    options = lib.mkDefault "--delete-older-than 7d";
  };

  # Set basic system environment.
  environment = {
    systemPackages = [
      # nightly pinned by flake.lock; bump with:
      #   nix flake lock --update-input neovim-nightly-overlay
      neovim-nightly-overlay.packages.${pkgs.system}.default
    ] ++ (with pkgs; [
      git
      home-manager
      libiconv
    ]);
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

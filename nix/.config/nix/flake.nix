# Build:
#   sudo darwin-rebuild switch --flake ~/dotfiles/nix/.config/nix#default
{
  description = "YH nix-darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:LnL7/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";
    neovim-nightly-overlay.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ self, nix-darwin, nixpkgs, home-manager, ... }:

  let
    profile = import ./profile.nix;
    inherit (profile) username hostname useremail system;

    specialArgs = inputs // {
      inherit username hostname useremail system profile;
      lib = nixpkgs.lib;
    };
  in

  {
    darwinConfigurations = {
      default = nix-darwin.lib.darwinSystem {
        inherit system specialArgs;
        modules = [
          ./darwin/nix-core.nix
          ./darwin/system.nix
          ./darwin/brew.nix
          home-manager.darwinModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.${username} = import ./home/home.nix;
              backupFileExtension = "bak";
            };
          }
        ];
      };
    };
  };
}

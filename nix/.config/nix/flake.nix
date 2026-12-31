# Build:
#   sudo darwin-rebuild switch --flake ~/dotfiles/nix/.config/nix#default
{
  description = "YH nix-darwin system flake";

  inputs = {
    # 세 입력은 항상 같은 release 를 가리킬 것.
    # 다음 릴리스로 넘어갈 때는 셋을 함께 올린다 (한쪽만 올리면 skew 로 깨짐).
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
    nix-darwin.url = "github:LnL7/nix-darwin/nix-darwin-26.05";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # stable 에 없는 최신 버전이 필요한 패키지만 overlay 로 가져온다.
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    # flox 는 nixpkgs 에 없어서 자체 flake 로 받는다. 바이너리는 cache.flox.dev (darwin/nix-core.nix)
    flox.url = "github:flox/flox/latest";
  };

  outputs = inputs@{ self, nix-darwin, nixpkgs, nixpkgs-unstable, home-manager, ... }:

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
          {
            nixpkgs.overlays = [
              (import ./overlays/unstable.nix nixpkgs-unstable.legacyPackages.${system})
            ];
          }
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

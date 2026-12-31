# 예제 (flake 에서 import 하지 않음): nixpkgs 가 upstream 릴리스를 못 따라올 때
# 특정 태그로 직접 고정하는 overlay. 쓰려면 flake.nix 의 overlays 에 추가한다.
#
# 버전을 바꿀 때:
#   1. src.hash  <- `nix flake prefetch github:atuinsh/atuin/v<버전>` 의 hash
#   2. cargoDeps.hash 를 lib.fakeHash 로 두고 빌드 → 에러의 `got:` 값으로 교체
#   3. upstream crates/atuin/Cargo.toml 의 [features] 와 buildFeatures 대조
#      (nixpkgs 정의에 있는 feature 가 사라지면 빌드가 깨짐)
pkgs-unstable: final: prev: {
  atuin = pkgs-unstable.atuin.overrideAttrs (finalAttrs: old: {
    version = "18.26.0";

    src = pkgs-unstable.fetchFromGitHub {
      owner = "atuinsh";
      repo = "atuin";
      tag = "v${finalAttrs.version}";
      hash = "sha256-M7/+0jVkwD/ojZu84YaktMqvutkN3Xc3BAv6bnDjfQY=";
    };

    cargoDeps = pkgs-unstable.rustPlatform.fetchCargoVendor {
      inherit (finalAttrs) pname version src;
      hash = "sha256-VmfU/3mK9uJNr/Gq16YTcw5RHRfWWDnbQvyfyLPbHA8=";
    };

    # 18.26 에서 clipboard feature 가 사라짐
    buildFeatures = [
      "ai"
      "client"
      "daemon"
      "pty-proxy"
      "sync"
    ];
  });
}

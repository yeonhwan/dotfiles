# stable 에 없는 최신 버전이 필요한 패키지만 unstable 에서 가져온다.
pkgs-unstable: final: prev: {
  # threads / agent-history / mcp 는 18.24+ 필요
  atuin = pkgs-unstable.atuin;
}

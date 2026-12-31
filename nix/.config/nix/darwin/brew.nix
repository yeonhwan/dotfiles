{ ... }:
{
  homebrew = {
    enable = true;
    global.autoUpdate = false;

    onActivation = {
      # 선언에 없는 brew/cask 를 확인 없이 제거한다. 목록에서 빠뜨리면 조용히 사라진다.
      cleanup = "zap";
    };

    # 비워 둔다. mas 항목이 하나라도 있으면 선언 안 된 App Store 앱이 전부 제거 대상이 된다
    # (Homebrew 의 cleanup_items 는 목록이 비었을 때만 통째로 건너뛴다).
    masApps = { };

    # Homebrew 6.0 부터 비공식 tap 은 trusted 표시가 없으면 로드를 거부한다.
    # cleanup 이 매번 신뢰 스토어를 통째로 덮어쓰므로 수동 `brew trust` 는 남지 않는다.
    taps = [
      {
        name = "nikitabobko/tap";
        trusted = true;
      }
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
      "kubernetes-cli"
      "helm"
      "fonttools"
      "rbenv"
      "watchman"
      "cocoapods"
      "souffle"
      "swi-prolog"
      "cliclick" # omniwm init.luau 에서 모니터 전환 시 마우스 이동
    ];

    casks = [
      "aerospace"
      "omniwm"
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
      "vorssaint"
      "wireshark-app"
      "claude-code"
      "postman"
      "datagrip"
      "zen"
      "herdr-app"
    ];
  };
}

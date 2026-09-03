{pkgs, ...}:

{ 
  #nixpkgs package
  home.packages =  with pkgs; [
    # test
    cowsay 

    # environment
    stow 
    gcc
    cargo
    mkcert

    # terminal
    bat
    eza
    fd
    fselect
    fzf
    yazi
    zoxide
    pay-respects
    tldr
    ripgrep
    tmux
    tmuxinator
    httpie
    tree

    
    #shell
    zsh-syntax-highlighting
    zsh-autosuggestions
    zsh-fzf-tab
    nushell
    
    # dev
    go
    lazygit
    lazydocker
    bun
    tokei
    jq
    yq-go
    delta
    pgcli
    mycli
    k9s
    ngrok
    hyperfine
    just
    nil # nix lsp (prebuilt via binary cache; mason build fails)
    statix # nix linter used by lazyvim lang.nix extra

    # misc
    btop
    cmatrix
    fastfetch
    ffmpeg-full
    imagemagick
  ];
}

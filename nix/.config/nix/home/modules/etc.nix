{...}:
{
  programs.git = {
    enable = true;
    settings = {
      user = {
        email = "yeonhwan619@gmail.com";
        name = "yeonhwan";
      };
      init.defaultBranch = "main";
      pull.rebase = true;
      merge.tool = "nvimdiff";
    };
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
  };
}

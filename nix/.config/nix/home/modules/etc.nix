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
      merge.conflictstyle = "zdiff3";
      core.pager = "delta";
      interactive.diffFilter = "delta --color-only";
      delta = {
        navigate = true;
        line-numbers = true;
      };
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

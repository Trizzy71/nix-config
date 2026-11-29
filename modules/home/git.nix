{ ... }:
# -GIT-
# both the program and its configuration
{
  # github cli - PRs, issues, CI status, separate from git itself.
  # also makes git push/pull use gh's login, so `gh auth login` is the only setup step
  programs.gh.enable = true;

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "tristan"; # username
        email = "tristan.m.peterson@gmail.com"; # email
      };
      init.defaultBranch = "main"; # default branch
      pull.rebase = false; # plain merge on git pull
    };
  };
}

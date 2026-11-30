{ ... }:

# tristan's user environment on the mac - shell/cli/dev tools, same modules as linux.
# gui apps are homebrew casks in configuration.nix
{
  imports = [
    ../../modules/home/shell-env.nix
    ../../modules/home/kitty.nix
    ../../modules/home/git.nix
    ../../modules/home/dev.nix
    ../../modules/home/ai.nix
  ];

  home.username = "tristan";
  home.homeDirectory = "/Users/tristan";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}

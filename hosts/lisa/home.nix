{ ... }:

# second user's environment - shell and everyday apps, no dev toolchains
{
  imports = [
    ../../modules/home/shell-env.nix
    ../../modules/home/kitty.nix
    ../../modules/home/apps.nix
  ];

  home.username = "user2";
  home.homeDirectory = "/home/user2";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
}

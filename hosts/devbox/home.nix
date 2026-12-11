{ ... }:

# tristan's user environment on the devbox - everything for working in repos, nothing graphical
{
  imports = [
    ../../modules/home/shell-env.nix
    ../../modules/home/git.nix
    ../../modules/home/dev.nix
    ../../modules/home/ai.nix
  ];

  home.username = "tristan";
  home.homeDirectory = "/home/tristan";
  home.stateVersion = "26.05";

  home.sessionVariables.SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt"; # needed for python project

  programs.home-manager.enable = true;
}

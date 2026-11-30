{ pkgs, ... }:

# -SSH-
# config for secure shell access. keys live in each user's module
{
  # kitty's terminfo, so ssh-ing in from kitty works on hosts without kitty (devbox)
  environment.systemPackages = [ pkgs.kitty.terminfo ];

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };
}

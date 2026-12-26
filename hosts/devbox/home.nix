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

  # -JOB SCOUT-
  # picks a few job postings every weekday morning. the script and its prompt live in my private agent-harness repo
  systemd.user.services.job-scout = {
    Unit.Description = "pick a few job postings to look at";
    Service = {
      Type = "oneshot";
      ExecStart = "%h/repos/agent-harness/loops/job-scout.sh";
      TimeoutStartSec = "15min";
      # user services don't get my shell's environment
      Environment = [
        "PATH=/etc/profiles/per-user/%u/bin:/run/current-system/sw/bin"
        "SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt"
      ];
    };
  };
  systemd.user.timers.job-scout = {
    Unit.Description = "weekday mornings, before I'm up";
    Timer = {
      OnCalendar = "Mon..Fri 05:00";
      Persistent = true; # catch up if the vm was off
    };
    Install.WantedBy = [ "timers.target" ];
  };

  programs.home-manager.enable = true;
}

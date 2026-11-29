{ pkgs, inputs, ... }:

# -NOCTALIA-
# shell for niri - bar, launcher, lock, notifications, polkit prompts, wallpaper colours.
# swap with dms.nix - only one shell at a time. its config lives in modules/home/noctalia.nix
let
  # noctalia moves fast - same treatment as claude-code in ai.nix
  unstable = import inputs.nixpkgs-unstable { inherit (pkgs.stdenv.hostPlatform) system; };
in
{
  environment.systemPackages = [
    unstable.noctalia
    pkgs.playerctl # media keys in shell-noctalia.kdl
  ];

  # battery and power-profile widgets read these. wifi + bluetooth come from base.nix and bluetooth.nix
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
}

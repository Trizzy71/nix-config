{ pkgs, inputs, ... }:

# -DMS-
# dankmaterialshell (renamed dux modular shell upstream, still `dms`) - shell for niri, built on quickshell.
# swap with noctalia.nix - only one shell at a time. its niri binds live in modules/home/dms.nix
let
  # dms moves fast - same treatment as claude-code in ai.nix
  unstable = import inputs.nixpkgs-unstable { inherit (pkgs.stdenv.hostPlatform) system; };
in
{
  programs.dms-shell = {
    enable = true;
    package = unstable.dux-shell; # unstable renamed dms-shell, binary is still `dms`
    quickshell.package = unstable.quickshell;

    # started from shell-dms.kdl instead. the service would also start inside plasma
    systemd.enable = false;

    # these two pull stable's dgop + matugen, too old for this dms - unstable copies below
    enableSystemMonitoring = false;
    enableDynamicTheming = false;
  };

  environment.systemPackages = [
    unstable.dux-gop # renamed from dgop - process list + system monitor widgets
    unstable.matugen # wallpaper colours
  ];
}

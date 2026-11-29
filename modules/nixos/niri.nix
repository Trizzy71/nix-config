{ pkgs, ... }:

# -NIRI-
# the compositor - scrolling tiling, windows are columns on an endless strip.
# needs one shell on the host for a bar/launcher/lock: noctalia.nix or dms.nix.
# sits next to plasma.nix for now - pick the session at the sddm login. config files live in modules/home/niri.nix
{
  programs.niri.enable = true; # session for sddm, portals, keyring

  environment.systemPackages = [
    pkgs.xwayland-satellite # x11 apps (steam) - niri starts it on its own when it's installed
  ];

  # nvidia holds on to freed vram in wayland compositors - niri climbs toward 1GiB without this.
  # from the niri wiki, does nothing on amd
  environment.etc."nvidia/nvidia-application-profiles-rc.d/50-niri-vram.json".text = builtins.toJSON {
    rules = [
      {
        pattern = {
          feature = "procname";
          matches = "niri";
        };
        profile = "niri vram";
      }
    ];
    profiles = [
      {
        name = "niri vram";
        settings = [
          {
            key = "GLVidHeapReuseRatio";
            value = 0;
          }
        ];
      }
    ];
  };
}

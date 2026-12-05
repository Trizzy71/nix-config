{ ... }:

# -DISPLAY MANAGER-
# the login screen. stays the same when the desktop changes.
{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  # electron apps + spotify run native on wayland instead of xwayland.
  # nothing to do with sddm - it's here because this file stays when the desktop changes
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}

{ lib, pkgs, ... }:

# -DISPLAY MANAGER-
# the login screen. stays the same when the desktop changes.
let
  # sddm 0.21.0's wayland greeter quits the moment I log in, racing the switch to my session's vt.
  # when it loses, sddm marks the session failed, kills it 60s later and puts the greeter back on screen -
  # that was niri "crashing" on jensen (sddm#2129). fixed upstream after 0.21.0, drop this once nixpkgs ships it
  sddm = pkgs.kdePackages.sddm.override {
    sddm-unwrapped = pkgs.kdePackages.sddm.unwrapped.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [
        (pkgs.fetchpatch {
          name = "greeter-dont-quit-on-last-window-closed.patch";
          url = "https://github.com/sddm/sddm/commit/da0b64d8e2378c4bce16cbea6cac2ffc89ad1a4a.patch";
          hash = "sha256-APLtRhnOwsbuhaXBm/JTpYyRnsIRExHjuyeJrNZhNoU=";
        })
      ];
    });
  };
in
{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    package = lib.mkForce sddm; # plasma.nix sets the stock one
  };

  # electron apps + spotify run native on wayland instead of xwayland.
  # nothing to do with sddm - it's here because this file stays when the desktop changes
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}

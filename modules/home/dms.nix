{ lib, ... }:

# -DMS-
# dms's part of niri's config. swap with noctalia.nix - only one shell at a time.
# dms keeps its own settings in ~/.config/DankMaterialShell, written by its settings window - not in the repo
{
  xdg.configFile."niri/shell.kdl".source = ./niri/shell-dms.kdl;

  # dms writes wallpaper colours here. helix and bat follow kitty, so they change too
  programs.kitty.extraConfig = lib.mkAfter "include dank-theme.conf";
}

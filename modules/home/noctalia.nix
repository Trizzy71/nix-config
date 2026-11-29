{ lib, ... }:

# -NOCTALIA-
# noctalia config + its part of niri's config. swap with dms.nix - only one shell at a time
{
  xdg.configFile."niri/shell.kdl".source = ./niri/shell-noctalia.kdl;

  # noctalia's settings window saves to ~/.local/state/noctalia/settings.toml, not here.
  # to keep a change: `noctalia config export`, copy what I want into noctalia.toml, delete settings.toml
  xdg.configFile."noctalia/config.toml".source = ./niri/noctalia.toml;

  # noctalia writes wallpaper colours here. helix and bat follow kitty, so they change too
  programs.kitty.extraConfig = lib.mkAfter "include themes/noctalia.conf";
}

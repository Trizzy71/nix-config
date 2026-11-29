{ ... }:

# -NIRI-
# niri's own config - keybinds, layout, window rules. read-only from the repo.
# goes with modules/nixos/niri.nix, plus one shell: noctalia.nix or dms.nix
{
  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;
}

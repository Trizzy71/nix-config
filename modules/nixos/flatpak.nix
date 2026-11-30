{ inputs, ... }:

# -FLATPAK-
# Escape hatch for anything not worth packaging in nix, and for apps whose
# nixpkgs version lags the release branch. Deliberately a *second* place
# software can come from: `flatpak update` is its own update path, separate
# from nixos-rebuild.
#
# nix-flatpak adds flathub and installs whatever a module lists in
# services.flatpak.packages (sober in gaming.nix). taking one off the list
# uninstalls it. anything installed by hand is left alone.
{
  imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

  services.flatpak.enable = true;
}

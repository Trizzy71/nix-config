{ pkgs, inputs, ... }:

# -SLIPPI-
# melee online, run `slippi-launcher`. it can't update itself here - `nix flake update slippi-nix` does
{
  environment.systemPackages = [
    inputs.slippi-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}

{ pkgs, ... }:

# -POWER + MONITORING-
# cpu governor, and the tools to watch power and heat. gpu monitors live in the gpu-*.nix files
{
  powerManagement.cpuFreqGovernor = "performance";

  environment.systemPackages = with pkgs; [
    s-tui # live per-core stats
    lm_sensors # temps
    powertop # live c-state/power draw
  ];
}

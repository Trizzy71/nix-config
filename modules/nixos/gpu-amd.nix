{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  environment.systemPackages = with pkgs; [
    nvtopPackages.amd # gpu load and power. amd-only build, no cuda
  ];
}

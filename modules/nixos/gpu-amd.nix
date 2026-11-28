{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      vulkan-loader
    ];
  };

  environment.systemPackages = with pkgs; [
    nvtopPackages.amd # gpu load and power. amd-only build, no cuda
  ];
}

{ lib, modulesPath, ... }:

# devbox - always-on proxmox vm, the one working copy of my repos.
# ssh in from anything, one tmux session per repo. terminal only - no desktop, no gui apps
{
  imports = [
    "${modulesPath}/virtualisation/proxmox-image.nix" # disk layout, guest agent, and the image build - replaces a hardware file
    ../../modules/nixos/base.nix
    ../../modules/nixos/user-tristan.nix
    ../../modules/nixos/ssh.nix
    ../../modules/nixos/tailscale.nix
  ];

  networking.hostName = "devbox";
  nixpkgs.hostPlatform = "x86_64-linux";

  # release this host was first installed with - never change
  system.stateVersion = "26.05";

  # user-level config (dotfiles, user packages) lives in home.nix
  home-manager.users.tristan = ./home.nix;

  # -PROXMOX-
  # baked into the image, only read when it's restored. after that, change them in the proxmox ui
  proxmox.qemuConf = {
    name = "devbox";
    bios = "ovmf"; # uefi, so base.nix's systemd-boot works as-is
    cores = 4;
    memory = 8192; # MiB - rust and nix builds want the room
  };
  proxmox.qemuExtraConf = {
    cpu = "host"; # full cpu features instead of the generic qemu cpu
    onboot = 1; # start with the proxmox node
  };
  proxmox.cloudInit.enable = false; # config comes from this repo, not proxmox

  # the vm has no persistent efi vars - boot from the fallback path systemd-boot installs anyway
  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;

  # the image ships without a password. this only applies when the user is first created.
  # ssh is key-only so it's just for sudo + the proxmox console - run `passwd` on first login
  users.users.tristan.initialPassword = "changeme";

  # keep my user services running when I'm not logged in - the job scout timer in home.nix needs it
  users.users.tristan.linger = true;
}

{ pkgs, inputs, ... }:

# macbook - nix-darwin. the system side of the mac: homebrew casks, touch id sudo, nix itself.
# shell/cli/dev tools come from home.nix, same modules as linux
{
  imports = [
    inputs.home-manager.darwinModules.home-manager
    inputs.nix-homebrew.darwinModules.nix-homebrew
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  # nix-darwin release this mac started on - never change
  system.stateVersion = 6;
  system.primaryUser = "tristan"; # homebrew and system settings apply to this user

  # -NETWORK-
  networking.hostName = "macbook"; # starship and LAN see
  networking.computerName = "macbook"; # finder and airdrop see

  # block incoming connections and no reply to pings or port scans, firewall + stealth
  networking.applicationFirewall = {
    enable = true;
    enableStealthMode = true;
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # rebuild the mac - darwin-rebuild switch, the nrs of the mac
  environment.shellAliases.drs = "sudo darwin-rebuild switch --flake ~/repos/nix-config#macbook";

  environment.systemPackages = with pkgs; [
    nano
    wget
    qbittorrent # not a cask - brew disabled it, fails gatekeeper. bind it to proton's utun in its settings
  ];

  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

  # touch id for sudo, and inside tmux too
  security.pam.services.sudo_local = {
    touchIdAuth = true;
    reattach = true;
  };

  # -HOMEBREW-
  # nix-homebrew installs brew itself. homebrew.casks is the brewfile now
  nix-homebrew = {
    enable = true;
    user = "tristan";
    autoMigrate = true; # take over the brew that's already in /opt/homebrew
  };

  homebrew = {
    enable = true;
    enableZshIntegration = true; # brew on PATH
    onActivation.cleanup = "uninstall"; # a cask not listed gets uninstalled on switch - keeps its settings, zap would delete them

    # gui apps. cli tools live in nix, not here
    casks = [
      "etcher"
      "bambu-studio"
      "bitwarden"
      "discord"
      "firefox"
      "iina"
      "obsidian"
      "protonvpn"
      "spotify"
      "tailscale-app"
      "wifiman"
      "zed"
      "nessus"
    ];
  };

  # -HOME-MANAGER-
  # runs as part of darwin-rebuild, like base.nix does on nixos
  users.users.tristan.home = "/Users/tristan";
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-bak";
    extraSpecialArgs = { inherit inputs; };
    users.tristan = ./home.nix;
  };
}

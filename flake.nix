{
  description = "trizzy 71 nix config";

  # where packages and tools come from - exact versions are pinned in flake.lock
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11"; # stable release branch
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable"; # for the few packages that need to move faster, e.g. claude-code
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11"; # matches the nixpkgs release
      inputs.nixpkgs.follows = "nixpkgs"; # use the same nixpkgs as the system - saves storage, avoids version conflicts
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest"; # flatpaks listed in nix - latest release, main can break installs
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11"; # the mac's system config - matches the nixpkgs release
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-homebrew.url = "github:zhaofengli/nix-homebrew"; # installs homebrew itself on the mac
    slippi-nix = {
      url = "github:lytedev/slippi-nix"; # melee online - slippi's official builds, repacked for nixos
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database"; # prebuilt "which package has this command" database, updated weekly
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # each configuration.nix lists everything on it
  outputs =
    { nixpkgs, nix-darwin, ... }@inputs:
    {
      nixosConfigurations = {
        jensen = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; }; # lets modules reach flake inputs
          modules = [ ./hosts/jensen/configuration.nix ];
        };

        lisa = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [ ./hosts/lisa/configuration.nix ];
        };

        qtile-node = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [ ./hosts/qtile-node/configuration.nix ];
        };

        devbox = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [ ./hosts/devbox/configuration.nix ];
        };
      };

      # mac - nix-darwin, with home-manager inside it like the nixos hosts
      darwinConfigurations.macbook = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit inputs; };
        modules = [ ./hosts/macbook/configuration.nix ];
      };

      # `nix fmt` formats every .nix file in the repo
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
      formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-tree; # the mac
    };
}

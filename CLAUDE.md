# nix-config

Public repo. The tree in `readme.md` has a comment for every file - check it before blind file reads.
Be as critical as you can about structure and content while working with the flake.

## Rules
- modules never import other modules. the host's configuration.nix or home.nix lists every module it uses.
- every package lives in one module, named for what it's for. don't list it twice.
- claude-code comes from nixpkgs-unstable (ai.nix, devbox only). other fast-moving packages get the same treatment.
- the desktop is swappable: plasma.nix is the desktop, display-manager.nix and the rest stay when it changes.
- niri's shell is swappable the same way: a host lists noctalia.nix or dms.nix (nixos + home), never both.

## Hosts
- jensen - nvidia desktop
- lisa - amd desktop kept minimal - no dev toolchains, no ai, no git.nix
- devbox - proxmox vm, the one working copy of my repos. terminal only - proxmox-image.nix from nixpkgs instead of a hardware file
- qtile-node - exit node, generic - hardware-generic.nix finds disks by label, no generated hardware file
- macbook - nix-darwin + nix-homebrew. configuration.nix has the casks, touch id sudo, home-manager wiring. home.nix shares modules/home

## Writing
- Code comments are always in my voice.
- readme*.md and reference.md are my personal knowledge, not yours. Keep them up to date after changes.
- I rebuild with `nrs` (mac: `drs`). You check with `nix fmt` and `nix eval` on the host's drvPath.

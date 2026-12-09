## Overview

Welcome to my `nix-config` repo! This space is all about my journey into modularization and version control, learning as I go.

### Goals

I'd like to keep things:
- [x] Version Controlled
- [x] Modular
- [ ] Secrets (For API keys and Tailscale access. I will probably use `sops-nix` or `agenix`)

### Hosts Overview

| Host | Type | Notes |
|---|---|---|
| `jensen` | NixOS | My gaming and work desktop, NVIDIA 4070 Ti Super, KDE Plasma 6 with niri next to it |
| `lisa` | NixOS | Another gaming desktop, AMD RX 480, KDE Plasma 6, kept minimal |
| `devbox` | NixOS | Always-on Proxmox VM, the working copy for my repos. SSH in from anything, terminal only |
| `qtile-node` | NixOS | Tailscale exit node, generic - one config for any number of machines |
| `macbook` | nix-darwin | MacBook Air, homebrew casks declared in nix, home-manager inside |

## Repo Structure
*Maintained by Claude*

```
nix-config
├── flake.lock                           # exact version #s and hashes
├── flake.nix                            # table of contents - inputs, plus a block per machine
├── hosts                                # one folder per machine
│   ├── jensen                           # gaming + work desktop (NVIDIA), named for the nvidia ceo
│   │   ├── configuration.nix            # everything on the machine - imports, hostname, stateVersion
│   │   ├── hardware-configuration.nix   # generated on install - disks, kernel modules
│   │   └── home.nix                     # user environment - which modules/home files tristan gets
│   ├── lisa                             # taryn's gaming desktop (AMD), kept minimal, named for the amd ceo
│   │   ├── configuration.nix
│   │   ├── hardware-configuration.nix
│   │   └── home.nix
│   ├── devbox                           # proxmox vm - all my repos live here, terminal only
│   │   ├── configuration.nix            # no hardware file - nixpkgs' proxmox-image.nix covers disks + boot
│   │   └── home.nix                     # shell, git, dev, ai
│   ├── macbook                          # nix-darwin
│   │   ├── configuration.nix            # the system side - homebrew casks, touch id sudo, `drs`
│   │   └── home.nix                     # shell, git, dev - same modules as linux
│   └── qtile-node                       # tailscale exit node - generic, installs on any x86_64 UEFI box
│       ├── configuration.nix
│       ├── hardware-generic.nix         # hand-written, finds disks by label instead of UUID
│       └── home.nix                     # shell, git
├── modules
│   ├── nixos                            # system-wide - imported by a host's configuration.nix
│   │   ├── base.nix                     # every NixOS host - boot, network, locale, nix, home-manager, `nrs`, fwupd, oomd
│   │   ├── plasma.nix                   # the desktop (plasma 6) - swap for another desktop and keep the rest
│   │   ├── niri.nix                     # niri compositor - next to plasma on jensen for now
│   │   ├── noctalia.nix                 # niri shell - bar, launcher, lock, wallpaper colours (swap with dms.nix)
│   │   ├── dms.nix                      # niri shell - dankmaterialshell (swap with noctalia.nix)
│   │   ├── display-manager.nix          # sddm login screen, wayland
│   │   ├── audio.nix                    # pipewire, rtkit
│   │   ├── bluetooth.nix                # bluetooth stack
│   │   ├── fonts.nix                    # font packages
│   │   ├── lan.nix                      # avahi, printing, kdeconnect
│   │   ├── desktop-apps.nix             # KDE apps, libreoffice, obs, system-wide
│   │   ├── flatpak.nix                  # flatpak + flathub, via nix-flatpak - modules list apps in services.flatpak.packages
│   │   ├── gaming.nix                   # steam, launchers, sober (host also imports flatpak.nix)
│   │   ├── power.nix                    # cpu governor, s-tui, powertop, lm_sensors
│   │   ├── gpu-amd.nix                  # amd settings, nvtop (amd build)
│   │   ├── gpu-nvidia.nix               # nvidia settings, open kernel, power management, nvidia-smi
│   │   ├── ssh.nix                      # openssh, key-only login, kitty's terminfo
│   │   ├── tailscale.nix                # joins the tailnet
│   │   ├── tailscale-exit-node.nix      # advertises as an exit node (host also imports tailscale.nix)
│   │   ├── user-taryn.nix               # user account
│   │   └── user-tristan.nix             # user account + ssh key
│   └── home                             # per-user - imported by a host's home.nix, also works on the mac
│       ├── ai.nix                       # claude-code from unstable, links ~/.claude to my private agent-harness
│       ├── apps.nix                     # gui apps - firefox, obsidian, zed, spotify, discord, signal, telegram, localsend, mpv, bitwarden, clipboard
│       ├── dev.nix                      # rust/go/nix/python toolchains, just, direnv
│       ├── git.nix                      # my username/email, basic settings, gh
│       ├── kitty.nix                    # the terminal - only on hosts with a screen
│       ├── niri.nix                     # niri's config.kdl - binds, layout, window rules
│       ├── noctalia.nix                 # noctalia config + its niri binds, kitty follows its colours
│       ├── dms.nix                      # dms's niri binds, kitty follows its colours
│       ├── niri/                        # the actual config files the three above point at
│       └── shell-env.nix                # my shell environment - zsh, starship, nvim, tmux, nix-index + comma, cli tools every host uses
├── README.md                            # you are here
├── reference-cli.md                     # cheat-sheet for CLI tools in modules/home/shell-env.nix
├── reference-dev.md                     # cheat-sheet for modules/home/dev.nix
```

### How you should read it

1. `flake.nix` - lists the machines. Each one points at a single file.
2. `hosts/<machine>/configuration.nix` - the whole machine at a glance: every module it uses, plus anything exclusive to a single machine.
3. `hosts/<machine>/home.nix` - same idea for the user: which `modules/home` files they get.
4. Any single module is a small, self-contained chunk you can copy into your own config.

`modules/nixos` files only work in a `configuration.nix`, `modules/home` files only work in a `home.nix`. Mixing them up will print "option does not exist".

Modules never import other modules. A machines entire state can be summed up in two files, the `configuration.nix` and `home.nix`. This keeps things flat and easy to read.

## Why did I build it this way?

NixOS for me started as a weekend AI project. The declarative, reproduceable nature of things is just what I wanted from an operating system. After months of building and tidying, I am confident that my config can be used as a learning tool for others. Using flakes means I can have a single foundation for all of my hosts. Home-manager lets me rebuild system state and user config with a single command. I chose to include Flatpaks as an escape hatch, so that you can install any programs you like without needing to dive into the configuration files. The Mac uses `nix-darwin` with home-manager inside, the same as the NixOS hosts. Tying in `nix-homebrew` means one command switches the system and the user and I can reuse any of my current modules.

## Setting Up a New Host
TODO

## Adding an Exit Node
TODO

## Setting Up the Devbox
TODO

## Setting Up a Mac
TODO

## See something I should fix? Module missing? Message me on LinkedIn or open an issue, I'm always learning.

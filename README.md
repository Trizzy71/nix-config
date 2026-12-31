## Trizzy71/nix-config

Welcome to my `nix-config`! Designed to be a simple entry into the world of NixOS. Designed to be a simple example to learn the general structure of [`flakes`](https://wiki.nixos.org/wiki/Flakes) and [`home-manager`](https://wiki.nixos.org/wiki/Home_Manager). Plasma/Wayland gaming on AMD and NVIDIA hardware, a VM, example of multi-host exit-nodes, and keeping the same shell environment and declarative nature in MacOS using [`nix-darwin`](https://github.com/nix-darwin/nix-darwin?tab=readme-ov-file#readme)!

## Hosts Overview

| Host | Type | Notes |
|---|---|---|
| `jensen` | NixOS | NVIDIA gaming desktop, NVIDIA 4070 Ti Super, KDE Plasma 6 with niri next to it |
| `lisa` | NixOS | AMD gaming desktop, AMD RX 480, KDE Plasma 6, kept minimal |
| `devbox` | NixOS | Always-on Proxmox VM, the working copy for my repos. Terminal only |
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
│   ├── lisa                             # second desktop (AMD), kept minimal, named for the amd ceo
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
│   │   ├── slippi.nix                   # melee online - slippi launcher from the slippi-nix flake
│   │   ├── power.nix                    # cpu governor, s-tui, powertop, lm_sensors
│   │   ├── gpu-amd.nix                  # amd settings, nvtop (amd build)
│   │   ├── gpu-nvidia.nix               # nvidia settings, open kernel, power management, nvidia-smi
│   │   ├── ssh.nix                      # openssh, key-only login, kitty's terminfo
│   │   ├── tailscale.nix                # joins the tailnet
│   │   ├── tailscale-exit-node.nix      # advertises as an exit node (host also imports tailscale.nix)
│   │   ├── user-user2.nix               # user account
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

## Why did I build it this way?

NixOS for me started as a weekend AI project. The declarative, reproducible nature of things is just what I wanted from an operating system. After months of building and tidying, I am confident that my config can be used as a learning tool for others. Using flakes means I can have a single foundation for all of my hosts. Home-manager lets me rebuild system state and user config with a single command. I chose to include Flatpaks as an escape hatch, so that you can install any programs you like without needing to dive into the configuration files. The Mac uses `nix-darwin` with home-manager inside, the same as the NixOS hosts. Tying in `nix-homebrew` means one command switches the system and the user and I can reuse any of my current modules.

## Setting Up a New Host
There are quite a few things someone new would have to change, sorta looks like this:
1. Fork and clone the repo.
2. Rename the user in the user module, the home.nix module, and git.nix. Replace the SSH keys.
3. Copy the generated `hardware-configuration.nix` from your NixOS install into your forked repo.
4. Run `nrs` from the repo path.

## See something I should fix? Module missing? Message me on LinkedIn or open an issue, I'm always learning.

## Project Status
I'd like to work on pulling out the personal information and roadblocks to other people using this repo as-is. It's still my daily driver so I am working weekly to get things more and more polished.

## Overview

Welcome to my `nix-config` repo! This space is all about my journey into modularization and version control, learning as I go.

### Goals

I'd like to keep things:
- [x] Version Controlled
- [x] Modular
- [ ] Secrets (For API keys and Tailscale access. I will probably use `sops-nix` or `agenix`)

## What's Inside

This repo contains:
- NixOS system configs and modules
- `home-manager` configurations

### Hosts Overview

| Host | Type | Notes |
|---|---|---|
| `jensen` | NixOS | My gaming and work desktop, NVIDIA 4070 Ti Super, KDE Plasma 6 with niri next to it |
| `lisa` | NixOS | Taryn's gaming desktop, AMD RX 480, KDE Plasma 6, kept minimal |
| `devbox` | NixOS | Always-on Proxmox VM, the one working copy of my repos. SSH in from anything, terminal only |
| `qtile-node` | NixOS | Tailscale exit node, generic - one config for any number of machines |
| `macbook` | nix-darwin | MacBook Air, homebrew casks declared in nix, home-manager inside |

## Repo Structure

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
│   │   └── home.nix                     # shell, git, dev, ai - same modules as linux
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
│   │   ├── display-manager.nix          # sddm login screen, wayland - patched for the greeter race that kicked niri back to login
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
│       ├── ai.nix                       # claude-code from unstable
│       ├── apps.nix                     # gui apps - firefox, obsidian, zed, spotify, discord, signal, telegram, localsend, mpv, bitwarden, clipboard
│       ├── dev.nix                      # rust/go/nix/python toolchains, just, direnv
│       ├── git.nix                      # my username/email, basic settings, gh
│       ├── kitty.nix                    # the terminal - only on hosts with a screen
│       ├── niri.nix                     # niri's config.kdl - binds, layout, window rules
│       ├── noctalia.nix                 # noctalia config + its niri binds, kitty follows its colours
│       ├── dms.nix                      # dms's niri binds, kitty follows its colours
│       ├── niri/                        # the actual config files the three above point at
│       └── shell-env.nix                # my shell environment - zsh, starship, helix, tmux, nix-index + comma, cli tools every host uses
├── readme.md                            # you are here
├── readme-cli.md                        # cheat-sheet for CLI tools in modules/home/shell-env.nix
├── readme-dev.md                        # cheat-sheet for modules/home/dev.nix
├── reference.md                         # quick commands and notes
└── todo.md                              # ideas and fixes I haven't got to yet
```

### How to read it

1. `flake.nix` - lists the machines. Each one points at a single file.
2. `hosts/<machine>/configuration.nix` - the whole machine at a glance: every module it uses, plus anything only that machine has.
3. `hosts/<machine>/home.nix` - same idea for the user: which `modules/home` files they get.
4. Any module - each one is a small, self-contained chunk you can copy into your own config.

`modules/nixos` files only work in a `configuration.nix`, `modules/home` files only work in a `home.nix`. Mixing them up is the classic "option does not exist" error.

Modules never import other modules. Each `configuration.nix` and `home.nix` lists everything that machine or user gets, so you can read one file and know the whole picture.

## Why did I build it this way?

I chose to use flakes and home-manager. Flakes provide a single foundation for each of my hosts and the flake.lock that pins my versions of nixpkgs and home-manager which helps manage all of my machines from a single repo. Home-manager as a NixOS module means that a single `nixos-rebuild switch` on my hosts applies to the system AND the user config in one go. Flatpak being included alongside nix gives you a way to install packages which follow their own update cycle and are not tied to this config. The Mac runs `nix-darwin` with home-manager inside it, the same way the NixOS hosts work: one `drs` switches the system and the user. Shell and tui packages come from the same `modules/home` files as linux. GUI apps are homebrew casks listed in `hosts/macbook/configuration.nix`, and `nix-homebrew` installs homebrew itself, so a cask I take off the list gets uninstalled on the next switch. App store apps are still by hand.

## Setting Up a New Host

1. Start by booting the installer ISO that matches the release, then partition and mount it.
2. Clone the repo straight to where it'll live permanently — since `/mnt` becomes `/` after reboot, cloning to `/mnt/home/<user>/repos/nix-config` lands it at `~/repos/nix-config` with no extra move later: `mkdir -p /mnt/home/<user>/repos && git clone <repo-url> /mnt/home/<user>/repos/nix-config`.
3. Run `nixos-generate-config --root /mnt --no-filesystems --show-hardware-config > /mnt/home/<user>/repos/nix-config/hosts/<host>/hardware-configuration.nix`.
4. Use `blkid` to fill in any placeholder UUIDs (ex. `/mnt/3tb-data` (the steam library ssd) on `jensen`)
5. Run `nixos-install --root /mnt --flake /mnt/home/<user>/repos/nix-config#<host>`. It asks for a root password at the end.
6. Set the user's password before rebooting - no password is in the repo, so without this the login screen won't let them in: `nixos-enter --root /mnt -c 'passwd <user>'`. Then reboot.
7. The repo was cloned as root during install, so fix ownership before it bites you later: `sudo chown -R <user>:users ~/repos/nix-config`.

## Adding an Exit Node

`qtile-node` doesn't use a generated hardware file, so the same config installs on as many machines as I want.

1. Boot the installer. Partition with a GPT table: a ~1G EFI partition and the rest for root. **The labels matter** - that's how the config finds the disks:
   `mkfs.fat -F 32 -n boot /dev/<efi>` and `mkfs.ext4 -L nixos /dev/<root>`
2. `mount /dev/disk/by-label/nixos /mnt && mkdir -p /mnt/boot && mount /dev/disk/by-label/boot /mnt/boot`
3. Clone the repo as in step 2 above, then `nixos-install --root /mnt --flake /mnt/home/tristan/repos/nix-config#qtile-node`. Skip `nixos-generate-config`.
4. Before rebooting, `nixos-enter --root /mnt -c 'passwd tristan'`. Reboot, then `sudo tailscale up` and approve the exit node in the tailscale admin console.

Every node gets the hostname `qtile-node`; tailscale de-dupes them as `qtile-node-1`, `-2`, etc. Rename one with `sudo tailscale set --hostname <name>`.

**Converting an existing install** (with UUIDs, not labels): label the partitions first or it won't boot - `sudo e2label /dev/<root> nixos`, then `nix shell nixpkgs#dosfstools` and `sudo $(which fatlabel) /dev/<efi> boot`, then `nrs`. The previous generation is still in the boot menu if anything goes wrong.

## Setting Up the Devbox

`devbox` isn't installed from the ISO - it's built as a ready-to-boot Proxmox backup file and restored. Cores, memory and bios are in `hosts/devbox/configuration.nix` and only matter at restore time.

1. On `jensen` (the mac can't build linux): `nix build ~/repos/nix-config#nixosConfigurations.devbox.config.system.build.VMA`. The first build compiles Proxmox's patched qemu, so it takes a while.
2. Copy it to the Proxmox node: `scp result/vzdump-qemu-devbox.vma.zst root@<proxmox>:/var/lib/vz/dump/`
3. On the node: `qmrestore /var/lib/vz/dump/vzdump-qemu-devbox.vma.zst <vmid> --unique true --storage local-lvm`. **`--unique` matters** - the image has an all-zero MAC address.
4. Grow the disk (the image is only as big as its contents, it fills the disk on boot): `qm resize <vmid> virtio0 +100G`, then `qm start <vmid>`.
5. Proxmox console, log in as tristan / `changeme`, `passwd`, then `sudo tailscale up`.
6. From then on it's an ordinary host: `ssh devbox`, clone this repo to `~/repos/nix-config`, and `nrs` on the box itself. No `--target-host` needed.
7. Git access: `gh auth login` (GitHub.com, HTTPS, web browser). git.nix already points git at gh's login - don't run `gh auth setup-git`, the git config is read-only. Don't rely on ssh agent forwarding either - long-running tmux sessions keep a stale agent socket after you reconnect.
8. Back it up: a scheduled Proxmox backup of the VM. One working copy means one copy, so keep pushing branches too.

## Setting Up the Mac

1. Install nix (the official installer, multi-user), clone this repo to `~/repos/nix-config`.
2. Before the first switch, check what brew would remove - anything not in `homebrew.casks` gets uninstalled: `brew list --cask` and `brew list --formula`. Add what I want to keep to the list first.
3. First switch, since `darwin-rebuild` isn't installed yet: `sudo nix run nix-darwin/nix-darwin-26.05#darwin-rebuild -- switch --flake ~/repos/nix-config#macbook`
4. If it stops on files in `/etc` it doesn't recognise (`/etc/zshrc`, `/etc/bashrc`), rename them to `<name>.before-nix-darwin` and run it again.
5. Open a new terminal. From then on it's `drs`.

## Niri on Jensen

Niri sits next to Plasma - pick the session in the bottom corner of the SDDM login screen. Plasma stays as the fallback, and the previous generation is in the boot menu if anything goes wrong.

- **Swapping the shell** (noctalia ↔ DMS): change `noctalia.nix` to `dms.nix` in *both* `hosts/jensen/configuration.nix` and `hosts/jensen/home.nix`, then `nrs` and log out/in. Listing both is a build error - they'd fight over `niri/shell.kdl`.
- **First login**: `Mod+Shift+/` shows every bind. `Mod+T` kitty, `Mod+Space` launcher, `Mod+O` overview, `Mod+Shift+Comma` shell settings.
- **Wallpaper colours**: drop images in `~/Pictures/Wallpapers` and pick one in the shell's settings. Kitty (so helix and bat too) and niri's borders follow it.
- **Keeping noctalia changes**: the settings window saves to `~/.local/state/noctalia/settings.toml`. `noctalia config export` shows everything merged - copy what I want into `modules/home/niri/noctalia.toml`, then delete `settings.toml`.
- **Checking niri config without logging in**: `niri validate -c modules/home/niri/config.kdl`.

## See something I should fix? Module missing? Message me on LinkedIn or open an issue, I'm always learning.

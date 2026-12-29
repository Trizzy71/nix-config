## CLI Tools
*Maintained by Claude*

Cheat sheet for running this repo, then everything in `modules/home/shell-env.nix` - what each thing is and the commands I'll forget.

### Nix

- `nrs` rebuilds a NixOS host - defined once in `modules/nixos/base.nix`. No `#host` needed, `nixos-rebuild` picks the flake host matching the hostname. Long form: `sudo nixos-rebuild switch --flake ~/repos/nix-config#jensen`
- `drs` rebuilds the macbook, in `hosts/macbook/configuration.nix`. Long form: `sudo darwin-rebuild switch --flake ~/repos/nix-config#macbook`
- `switch` can be swapped for `boot` if there are huge changes.
- `nix run nixpkgs#package-name` tests a package without installing it.
- `nix fmt` formats every .nix file in the repo.
- Mac apps are `homebrew.casks` in `hosts/macbook/configuration.nix` - add or remove one there and switch. Casks not on the list get uninstalled.
- New machine: clone to `~/repos/nix-config` and switch, no extra steps. A brand new install (partitioning, hardware-configuration.nix) or the Mac's first switch: see `README.md`.

### Channel policy

`nixpkgs`, `home-manager` and `nix-darwin` are pinned to the **26.11 release branch**: `nixos-26.11`, `release-26.11`, `nix-darwin-26.11`.

- home-manager's options only sync up with `nixpkgs` within a release, so they're versioned together on purpose. `nix flake update` brings backported fixes instead of months of changes. Commit `flake.lock` after every update.
- `nixpkgs-unstable` is the exception, for packages that need to move faster. It's imported where it's used with `let unstable = ...` at the top of the module: `modules/home/ai.nix` (claude-code), `modules/nixos/dms.nix` (dms-shell, quickshell, dgop, matugen), `modules/nixos/noctalia.nix` (noctalia). Copy that pattern if something else needs unstable.
- Newer claude-code: `nix flake update nixpkgs-unstable`, rebuild, commit `flake.lock`. The model it uses is set by claude-code and the account, not nix.
- `system.stateVersion` (each `hosts/*/configuration.nix`) and `home.stateVersion` (each `home.nix`) record the release a host was first installed with. Never change them.

### Navigation

- `eza` - better `ls`. `ll` is aliased to `eza -la --git` for a long listing with git status, `eza --tree` for a tree view.
- `zoxide` - learns directories I visit. After `cd`-ing into a place a few times, `z partial-name` jumps straight there from anywhere. `zi` does the same but with an fzf picker if I can't remember the exact name.
- `lf` - terminal file manager. Launch with `lf`, move with arrows or `hjkl`, `d`/`y`/`p` cut/copy/paste, `q` to quit. Hidden files are shown by default (set in the config).
- `fzf` - fuzzy finder. Wired into zsh: `Ctrl+r` searches history, `Ctrl+t` picks a file, `Alt+c` cd's into a folder. Also works piped: `vim $(fzf)`.

### History

- zsh keeps 50k lines, shared across terminals, no duplicates. Start a command with a space to keep it out of history.

### Editors

- `nvim` - the editor, `vim` is aliased to it. `nvim file` to open, `i` for insert mode, `Esc` back to normal, `:w` save, `:q` quit, `:wq` both.
- Telescope pickers (leader is `\`): `\ff` find files, `\fg` grep across the project, `\fb` open buffers. Gitsigns marks changed lines in the gutter.

### Multiplexer

- `tmux` - `tmux` to start a session, `Ctrl+b c` new window, `Ctrl+b %`/`"` split panes, `Ctrl+b d` detach, `tmux attach` to get back in. `t <repo>` attaches to that repo's session or starts one in `~/repos/<repo>` (tab-completes), `tmux ls` lists them.

### System info / monitoring

- `fastfetch` (`ff`) - system info banner.
- `btop` - resource monitor. Launch with `btop`, `q` to quit.
- `tldr` - simplified man pages. `tldr tar`, `tldr nmap`, etc instead of wading through a full man page.

### Network

- `nmap` - `nmap -sn 192.168.1.0/24` for a quick scan of what's on the LAN, `nmap localhost` to check open ports on this machine.
- `mtr host` - live traceroute, shows where along the path packets get lost or slow.
- `dig example.com` - DNS lookup, `dig +short example.com` for just the answer.

### Files / text

- `bat` - `cat` with syntax highlighting and line numbers. `bat file`, `bat --list-themes` to browse themes.
- `rg` - ripgrep. `rg pattern` searches file contents recursively, `rg -l pattern` just lists the files, `rg -i` ignores case.
- `fd` - find, simpler. `fd name` finds by name, `fd -e nix` finds by extension.
- `jq` - json. `jq . file.json` pretty-prints, `curl -s <url> | jq '.key'` pulls out one field.
- `ncdu` - `ncdu` in a folder to see what's eating space, arrows to dig in. `duf` for a quick view of mounted drives.
- `rsync` - `rsync -avh src/ dest/` to copy or sync. A trailing slash on `src` copies its contents, not the folder.
- `dust` - `dust` in a folder shows sizes as a tree, quicker than `ncdu` for a one-off look.
- `tree` - `tree -L 2` lists folders two levels deep.
- `sd` - sed, simpler: `sd 'old' 'new' file`, no escaping slashes.
- `procs` - readable `ps`. `procs name` filters.
- `tokei` - lines of code per language in the current folder.
- `hyperfine` - `hyperfine 'cmd one' 'cmd two'` benchmarks and compares commands.
- `watch` - `watch -n 2 duf` reruns a command every 2 seconds.
- `unzip` / `7z` - `unzip file.zip`, `7z x file.7z`.

### Missing commands (nix-index)

- Type a command that isn't installed and zsh says which package has it, instead of just "command not found".
- `, <command>` (comma) runs it once without installing anything - `, cowsay hi`. If more than one package has it, it asks which.
- `nix-locate bin/<name>` searches by hand, e.g. which package ships a library or a config file.

### Terminal (kitty)

- New tab: `Ctrl+Shift+t`. New split: `Ctrl+Shift+Enter`. Cycle layout (tall/stack): `Ctrl+Shift+l`.
- Font and theme are set in `modules/home/kitty.nix` already - nothing to configure here.

### Prompt (starship)

- Just runs - shows user@host, directory and git branch. User turns red as root. Nothing to invoke by hand.

### Misc

- `claude-code` - `claude` in a project directory. devbox only.
- `asciiquarium` - for fun. `asciiquarium`, `Ctrl+c` to stop watching fish swim across the terminal.

### Proxmox
```sh
pct list                      # all LXCs: ID, status, name
pct status <ID>               # running / stopped
pct enter <ID>                # shell inside the LXC
pct exec <ID> -- docker ps    # run one command without entering
pct config <ID>               # check features (nesting/keyctl), mounts, net
pct start <ID> / pct stop <ID> / pct reboot <ID>
```

### Docker (LXC)
```sh
docker ps                          # running containers + ports
docker ps -a                       # include stopped/crashed ones
docker logs -f --tail 100 <name>   # follow a container's logs
docker stats                       # live CPU/RAM per container
docker inspect <name>              # full config (mounts, networks, env)
docker restart <name>
docker compose ps                  # (in the compose project folder)
docker compose logs -f             # logs for the whole stack
docker compose pull && docker compose up -d   # update a stack
docker system df                   # what's using disk (images, volumes)
docker volume ls                   # list volumes
```

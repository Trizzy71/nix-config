# todo

## next up
- [ ] **check the sddm fix on jensen.** niri wasn't crashing: sddm's wayland greeter quits the moment I log in and races the vt switch (sddm#2129). sddm logs `Session started false`, kills the session 60s later and puts the greeter back, and the leftover niri froze the next login. display-manager.nix now patches sddm with the upstream fix. after `nrs` + a reboot, log into niri a few times and check `journalctl -b -u display-manager | grep 'Session started'` says true. drop the patch once nixpkgs ships sddm > 0.21.0.
- [ ] **ci: eval every host on push/pr.** a github action that runs `nix eval` on each host's `toplevel.drvPath` plus the mac's `system.drvPath`. it would have caught the dms-shell → dux-shell rename. easy - one workflow file, ~30 lines, no secrets. eval only, building jensen on github's runners is too slow.
- [ ] **ci: weekly flake.lock pr.** `DeterminateSystems/update-flake-lock` opens a pr with the new lock, the eval job above checks it. easy, ~20 lines, goes in with the eval workflow.

## later
- [ ] **one unstable import instead of three.** ai.nix, noctalia.nix and dms.nix each `import inputs.nixpkgs-unstable` - three evaluations of unstable, and only ai.nix allows unfree. an overlay that adds `pkgs.unstable` would load it once. it'd go in base.nix and the mac's configuration.nix (both need it). do it when a fourth package wants unstable.
- [ ] **disko for qtile-node.** partitions declared in nix instead of the mkfs/label steps in the readme - install becomes one `disko` run + `nixos-install`. do it next time I set up a node, not before.
- [ ] **nh.** `nh os switch` shows a package diff + readable build output, `nh clean --keep 5` keeps generations by count. polish over `nrs` and `nix.gc`.
- [ ] **app store apps via `homebrew.masApps`.** garageband, imovie, speedtest, steam link, ublock lite. needs each app's id (`mas search <name>`) and being signed in to the app store.
- [ ] **secrets (sops-nix or agenix).** only once there's a secret to keep, e.g. a tailscale auth key so a qtile-node joins without `tailscale up`.
- [ ] **plasma-manager.** plasma settings read-only from the repo, like niri. only if I keep changing plasma by hand.

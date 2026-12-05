{
  config,
  pkgs,
  inputs,
  ...
}:

# -AI-
# claude-code from nixpkgs-unstable so it updates faster than the 26.11 release.
# its rules, settings and hooks live in my private agent-harness repo - linked, so edits apply without a rebuild
let
  unstable = import inputs.nixpkgs-unstable {
    inherit (pkgs.stdenv.hostPlatform) system;
    config.allowUnfree = true; # claude-code is unfree
  };
  harness = "${config.home.homeDirectory}/repos/agent-harness";
in
{
  home.packages = [ unstable.claude-code ];

  home.file.".claude/CLAUDE.md".source = config.lib.file.mkOutOfStoreSymlink "${harness}/CLAUDE.md";
  home.file.".claude/settings.json".source =
    config.lib.file.mkOutOfStoreSymlink "${harness}/settings.json";
}

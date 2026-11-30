{ ... }:

# -KITTY-
# the terminal, on hosts with a screen. hosts I only ssh into skip it -
# helix and bat take their colours from the kitty I'm connecting from, and ssh.nix gives them kitty's terminfo.
# noctalia.nix and dms.nix add their colours to this config, so a host with a niri shell lists this too
{
  programs.kitty = {
    enable = true;
    # kitten themes writes to themes.conf, not managed by nix
    extraConfig = ''
      include themes.conf
      include light-theme.auto.conf
      include dark-theme.auto.conf
    '';
    settings = {
      font_size = 14;
      font_family = "JetBrainsMono Nerd Font"; # font family
      cursor_blink_interval = "0.5"; # cursor blink
      cursor_shape = "beam"; # cursor shape
      cursor_trail = 3; # cursor trail shows after moving more than 3 cells
      cursor_trail_decay = "0.1 0.4"; # how quickly the trail fades
      scrollback_lines = 10000; # scrollback buffer
      enable_audio_bell = false; # disable audio
      enabled_layouts = "tall,stack"; # layout configs
      tab_bar_style = "separator"; # flat tabs separated by a line, no powerline arrows
      tab_separator = " ┇"; # character between tabs
      active_tab_font_style = "bold"; # make the active tab stand out without arrows
    };
  };
}

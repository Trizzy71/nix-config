{ pkgs, inputs, ... }:

# my shell environment - zsh, prompt, editor, and the cli tools i use everywhere (mac included).
# the terminal itself is kitty.nix, only on hosts with a screen
{
  imports = [ inputs.nix-index-database.homeModules.nix-index ];
  # -PATH-
  home.sessionPath = [ "$HOME/.local/bin" ];

  # -PACKAGES-
  # shared by every host, mac included - linux-only stuff doesn't go here
  home.packages = with pkgs; [
    asciiquarium
    btop # tui resource monitor
    tldr # simplified man pages
    fastfetch # fast system information
    nmap
    eza # ls replacement
    ripgrep # grep, but fast
    fd # find, but simpler
    jq # json on the command line
    unzip
    p7zip
    ncdu # disk usage, interactive
    duf # disk free, readable
    curl
    rsync
    hyperfine # benchmark a command
    tokei # lines of code per language
    dust # disk usage as a tree
    procs # ps, readable
    sd # sed, simpler
    tree # directory tree
    mtr # traceroute + ping in one
    dnsutils # dig
    watch # rerun a command every few seconds, mac doesn't ship it
    yazi
  ];

  # -SESSION VARIABLES-
  # env variables set at shell start
  home.sessionVariables = {
    EDITOR = "hx"; # default text editor (sub for nano if need)
    LANG = "en_US.UTF-8"; # language settings (optional)
  };

  # -ZSH-
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true; # suggest commands while typing
    history = {
      size = 50000; # lines kept in memory
      save = 50000; # lines kept on disk
      ignoreAllDups = true; # a repeated command only shows up once
      ignoreSpace = true; # a command starting with a space isn't saved
      share = true; # every open terminal sees the others' history
    };
    syntaxHighlighting.enable = true; # syntax highlighting
    shellAliases = {
      # aliases for *every* host
      vim = "hx"; # vim to hx
      ".." = "cd .."; # parent directory
      ff = "fastfetch"; # sys info
      ll = "eza -la --git"; # stands for long list, lists hidden files as well
    };
    initContent = ''
      # t <repo>: attach to that repo's tmux session, or start one in ~/repos/<repo>
      t() { tmux new-session -A -s "$1" -c "$HOME/repos/$1"; }
      compdef '_files -W ~/repos -/' t # tab-completes repo names
    '';
  };

  # -TMUX-
  # one session per repo, see `t` above. detach with ctrl+b d, it keeps running
  programs.tmux = {
    enable = true;
    mouse = true; # scroll and click panes - matters from the phone and zed's terminal
    escapeTime = 0; # no lag on esc in helix
    historyLimit = 50000; # scrollback per pane
    terminal = "screen-256color"; # tmux-256color is missing on macos
  };

  # -STARSHIP PROMPT-
  programs.starship = {
    enable = true;
    settings = {
      format = "$directory$git_branch$character";
      directory = {
        style = "bold blue";
        repo_root_style = "bold purple";
        repo_root_format = "[$before_root_path]($style)[$repo_root]($repo_root_style)[$path]($style) ";
        truncation_length = 100;
        truncate_to_repo = false;
      };
      git_branch = {
        symbol = "";
        format = "[$symbol$branch]($style) ";
        style = "bold green";
      };
      character = {
        success_symbol = "[>](bold green)";
        error_symbol = "[>](bold red)";
      };
    };
  };

  # -HELIX CONFIGURATION-
  # named ANSI colors, palette comes from whatever terminal I'm in - kitty locally, or the one I ssh in from
  xdg.configFile."helix/themes/kitty-ansi.toml".text = ''
    "comment" = { fg = "gray", modifiers = ["italic"] }
    "keyword" = "magenta"
    "string" = "green"
    "function" = "blue"
    "type" = "yellow"
    "constant" = "cyan"
    "constant.numeric" = "cyan"
    "variable.builtin" = "red"
    "operator" = "cyan"
    "ui.selection" = { bg = "blue" }
  '';

  programs.helix = {
    enable = true;
    settings.theme = "kitty-ansi";
  };

  # -BAT CONFIGURATION-
  programs.bat = {
    enable = true;
    config = {
      theme = "ansi"; # follows terminal palette
      italic-text = "always"; # always use italic text
      pager = "less -FR"; # paging command
    };
  };

  # -LF FILE BROWSER-
  programs.lf = {
    enable = true;
    settings.hidden = true; # show hidden files
  };

  # -FZF-
  programs.fzf.enable = true; # ctrl+r history search, ctrl+t file picker, alt+c cd

  # -ZOXIDE-
  programs.zoxide.enable = true; # jump to frecent dirs with z

  # -NIX-INDEX-
  # type a command I don't have and zsh says which package has it.
  # `, <command>` runs it once without installing - like nix run, without knowing the package name
  programs.nix-index.enable = true;
  programs.nix-index-database.comma.enable = true;
}

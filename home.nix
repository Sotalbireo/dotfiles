{
  libx,
  pkgs,
  userName,
  ...
}:
{
  home.username = userName;
  home.homeDirectory = "/Users/${userName}";
  home.stateVersion = "26.11";

  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    # nix editing and formatting tools
    nil
    nixd
    nixfmt

    # common CLI utilities
    bat
    calc
    delta
    fastfetch
    ghq
    go-task
    jq
    peco
    wget

    # GNU userland replacements and extended shell tools
    coreutils
    findutils
    gawk
    gnugrep
    gnumake
    gnused
    time

    awscli2
  ];

  home.file = {
    pnpmrc = {
      source = ./misc/pnpmrc;
      target = ".pnpmrc";
    };
    sshconfig = {
      source = ./misc/sshconfig;
      target = ".ssh/config";
    };
  };

  editorconfig.enable = true;
  editorconfig.settings = {
    "*" = {
      charset = "utf-8";
      end_of_line = "lf";
      indent_style = "space";
      indent_size = "2";
      insert_final_newline = true;
      tab_width = "2";
      trim_trailing_whitespace = true;
    };
    "*.md" = {
      trim_trailing_whitespace = false;
    };
    "Taskfile.yml" = {
      indent_size = "2";
      indent_style = "space";
    };
  };

  imports = (libx.scanPaths ./programs/.);

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/sasaky/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "vim";
  };
}

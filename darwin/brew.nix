{
  config,
  inputs,
  userName,
  ...
}:
{
  homebrew.brews = [
    "openjdk"
    "rust"
    "tlrc" # Official tldr client written in Rust
    "superradcompany/tap/microsandbox"
  ];

  homebrew.casks = [
    # Automatic tiling window manager similar to xmonad
    "amethyst"
    # App for managing battery charging. (Also installs a CLI on first use.)
    "battery"
    # OpenAI's official ChatGPT desktop app
    "chatgpt"
    # Anti-virus and malware scanner
    "clamxav"
    # Anthropic's official Claude AI desktop app
    "claude"
    # Universal database tool and SQL client
    "dbeaver-community"
    # Voice and text chat software
    "discord"
    # Software custom-built for content creation
    "elgato-wave-link"
    # Collaborative team software
    "figma"
    "font-ipafont"
    "font-last-resort"
    "font-noto-color-emoji"
    "font-noto-sans-cjk"
    "font-noto-serif-cjk"
    # Terminal emulator that uses platform-native UI and GPU acceleration
    "ghostty"
    "launchos"
    "lm-studio"
    "mailspring"
    "obs" # nix管理のobsはDarwinモデルがない
    "orbstack"
    "parsec"
    "prismlauncher"
    "qlcolorcode"
    "qlstephen"
    "rectangle"
    "scroll-reverser"
    "yacreader"
  ];

  homebrew = {
    enable = true;
    enableZshIntegration = true;
    onActivation = {
      autoUpdate = true;
      # cleanup = "uninstall";
      upgrade = true;
    };
    taps = builtins.attrNames config.nix-homebrew.taps;
    user = userName;
  };

  nix-homebrew = {
    autoMigrate = true;
    enable = true;
    enableRosetta = false;
    mutableTaps = false;
    user = userName;

    taps = {
      "homebrew/homebrew-cask" = inputs.brew-cask;
      "homebrew/homebrew-core" = inputs.brew-core;
      # "lizardbyte/homebrew" = inputs.brew-lizardbyte;
      "superradcompany/homebrew-tap" = inputs.brew-superradcompany;
    };

    # Declarative Homebrew tap trust entries.
    # Note: The trust entries are _not_ removed if you remove them from those lists!
    # Use the `brew untrust` command to remove a trust entry.
    trust = {
      commands = [ ];
      taps = [
        "homebrew/homebrew-cask"
        "homebrew/homebrew-core"
        # "lizardbyte/homebrew"
        "superradcompany/homebrew-tap"
      ];
    };
  };
}

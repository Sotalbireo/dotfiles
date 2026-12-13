{ pkgs, ... }:
{
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    package = if pkgs.stdenv.hostPlatform.isDarwin then pkgs.ghostty-bin else pkgs.ghostty;

    settings = {
      adjust-cell-height = "35%";
      auto-update = "check";
      background = "1c2021";
      background-blur-radius = 16;
      background-opacity = 0.85;
      cursor-style = "block";
      font-family = "MomiageMono Nerd Font";
      font-size = 14;
      macos-titlebar-style = "tabs";
      mouse-hide-while-typing = true;
      mouse-scroll-multiplier = 2;
      theme = "Gruvbox Dark Hard";
      window-colorspace = "display-p3";
      window-padding-balance = true;
      window-padding-x = 16;
      window-padding-y = 4;
      window-save-state = "always";
    };
  };
}

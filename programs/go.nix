{ pkgs, ... }:
{
  programs.go = {
    enable = true;
    telemetry.mode = "off";
  };

  home.packages = with pkgs; [
    gopls
    go-tools
  ];
}

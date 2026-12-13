{ ... }:
{
  programs.bun = {
    enable = true;
    settings = {
      console = {
        depth = 3;
      };
      install = {
        lockfile = {
          print = "yaml";
        };
        minimumReleaseAge = 259200; # 3 days in seconds
      };
      smol = true;
      telemetry = false;
    };
  };
}

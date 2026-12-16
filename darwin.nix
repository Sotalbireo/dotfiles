{
  hostName,
  libx,
  self,
  system,
  userName,
  ...
}:
{
  system.stateVersion = 7; # 2026/11

  system.primaryUser = userName;
  users.users.${userName}.home = "/Users/${userName}";
  networking.computerName = hostName; # macOS computer name
  networking.hostName = hostName; # UNIX host name
  networking.localHostName = hostName; # Bonjour name
  system.configurationRevision = self.rev or self.dirtyRev or null;

  nixpkgs.hostPlatform = system;
  nixpkgs.config.allowUnfree = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "home-manager.backup";
    extraSpecialArgs = {
      inherit
        hostName
        libx
        system
        userName
        ;
    };
    users.${userName}.imports = [ ./home.nix ];
  };

  imports = (libx.scanPaths ./darwin/.) ++ [ ./base.nix ];
}

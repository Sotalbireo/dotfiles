{
  description = "My dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-darwin.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    homebrew-cask = {
      flake = false;
      url = "github:homebrew/homebrew-cask";
    };
    homebrew-core = {
      flake = false;
      url = "github:homebrew/homebrew-core";
    };
    lizardbyte-homebrew = {
      flake = false;
      url = "github:LizardByte/homebrew-homebrew";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
  };

  outputs =
    {
      home-manager,
      nixpkgs,
      nix-darwin,
      nix-homebrew,
      self,
      ...
    }@inputs:
    let
      userName = builtins.getEnv "USER";
      hostName = builtins.getEnv "HOST";
      inherit (nixpkgs) lib;
      libx = import ./libx { inherit lib; };
      args = {
        inherit
          hostName
          inputs
          lib
          libx
          nixpkgs
          nix-darwin
          nix-homebrew
          self
          userName
          ;
      };
    in
    {
      darwinConfigurations."${hostName}" = nix-darwin.lib.darwinSystem {
        modules = [
          ./darwin.nix
          home-manager.darwinModules.home-manager
          nix-homebrew.darwinModules.nix-homebrew
        ];
        specialArgs = args // {
          system = "aarch64-darwin";
        };
      };
    };
}

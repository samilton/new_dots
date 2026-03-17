{
  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nix-darwin, nixpkgs, home-manager }: {
    darwinConfigurations.workaholic = nix-darwin.lib.darwinSystem {
      modules = [
        {
          services.nix-daemon.enable = true;
          nix.settings.experimental-features = "nix-command flakes";

          system.configurationRevision = self.rev or self.dirtyRev or null;
          system.stateVersion = 4;

          nixpkgs.hostPlatform = "aarch64-darwin";

          users.users.sam = {
            name = "sam";
            home = "/Users/sam";
          };

          programs.zsh.enable = true;
        }
        home-manager.darwinModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.sam = {
            imports = [
              ./home/common.nix
              ./home/mac.nix
            ];
          };
        }
      ];
    };

    homeConfigurations.coder = home-manager.lib.homeManagerConfiguration {
      pkgs = import nixpkgs { system = "x86_64-linux"; };
      modules = [
        ./home/common.nix
        ./home/coder.nix
      ];
    };
  };
}

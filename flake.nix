{
  description = "wburn's NixOS dev VM";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";  # use our nixpkgs, not home-manager's own
    };
  };

  outputs = { self, nixpkgs, home-manager }: {
    nixosConfigurations.dev = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.users.wburn = import ./home.nix;
          home-manager.useGlobalPkgs = true;    # use system nixpkgs
          home-manager.useUserPackages = true;  # install user packages to profile
        }
      ];
    };
  };
}

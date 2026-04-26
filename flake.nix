{
  description = "Jason's NixOS dev VM";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
  };

  outputs = { self, nixpkgs }: {
    nixosConfigurations.dev = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";  # OrbStack VMs on Apple Silicon are ARM
      modules = [ ./configuration.nix ];
    };
  };
}

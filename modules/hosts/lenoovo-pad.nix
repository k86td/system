{ inputs, ... }:
{
  flake.nixosConfigurations.lenoovo-pad = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      ../../hosts/lenoovo-pad/configuration.nix
      inputs.determinate.nixosModules.default
      inputs.disko.nixosModules.disko
      inputs.impermanence.nixosModules.impermanence
      inputs.self.nixosModules.caches
      inputs.self.nixosModules.mediaserver
      inputs.self.nixosModules.tailscale
      inputs.self.nixosModules.ai
      inputs.self.nixosModules.claude-code
      inputs.self.nixosModules.appartment-search
      inputs.self.nixosModules.rhizome
    ];
  };
}

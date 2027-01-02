{
  description = "System Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-24.11";
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    gaul-tooling = {
      url = "github:k86td/gaul-tooling";
    };
    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/*";
    nix-openclaw.url = "github:openclaw/nix-openclaw";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    impermanence.url = "github:nix-community/impermanence";
    nixos-images = {
      url = "github:nix-community/nixos-images";
    };
    herdr.url = "github:ogulcancelik/herdr";
    appartment-search.url = "github:k86td/appartment-search";
    # Private: read over SSH, see modules/features/rhizome.nix.
    rhizome.url = "git+ssh://git@github.com/k86td/rhizome";
    # Only its claude-code recipe is used, see modules/features/claude-code.nix.
    nixpkgs-claude-code = {
      url = "github:nixos/nixpkgs/nixos-unstable";
      flake = false;
    };
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}

{ inputs, ... }:
{
  flake.nixosModules.claude-code =
    { lib, pkgs, ... }:
    {
      # claude-code is distributed under an unfree license.
      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "claude-code" ];

      # Newer than the main nixpkgs, without moving anything else: rhizome needs 2.1.318 or later.
      nixpkgs.overlays = [
        (_: prev: {
          claude-code =
            prev.callPackage "${inputs.nixpkgs-claude-code}/pkgs/by-name/cl/claude-code/package.nix"
              { };
        })
      ];

      environment.systemPackages = [
        pkgs.claude-code
        # GitHub CLI, used by claude-code for PR/issue workflows.
        pkgs.gh
        # herdr: agent multiplexer, shipped alongside claude-code.
        inputs.herdr.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}

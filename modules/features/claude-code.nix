{ inputs, ... }:
{
  flake.nixosModules.claude-code =
    { lib, pkgs, ... }:
    {
      # claude-code is distributed under an unfree license.
      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "claude-code" ];

      environment.systemPackages = [
        pkgs.claude-code
        # GitHub CLI, used by claude-code for PR/issue workflows.
        pkgs.gh
        # herdr: agent multiplexer, shipped alongside claude-code.
        inputs.herdr.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}

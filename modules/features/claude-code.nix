{ ... }:
{
  flake.nixosModules.claude-code =
    { lib, pkgs, ... }:
    {
      # claude-code is distributed under an unfree license.
      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "claude-code" ];

      environment.systemPackages = [ pkgs.claude-code ];
    };
}

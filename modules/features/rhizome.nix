{ inputs, ... }:
{
  flake.nixosModules.rhizome = {
    imports = [ inputs.rhizome.nixosModules.default ];

    services.rhizome = {
      enable = true;
      # 443 is already used by appartment-search.
      tailscalePort = 8443;
      settings = {
        # SHA-256 of the key kept on the phone, never the key itself.
        apps.cell.key_sha256 = "c6770cc3eb891584b30c1dd492f1ed79b756d8f37983f7d65dd82944ecc6d0d1";
        limits.plan_stop_percent = 80;
      };
    };

    # Claude login and token counts.
    environment.persistence."/persist".directories = [
      {
        directory = "/var/lib/rhizome";
        user = "rhizome";
        group = "rhizome";
        mode = "0700";
      }
    ];
  };
}

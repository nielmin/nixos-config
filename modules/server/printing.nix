{
  flake.modules.nixos.printing = { pkgs, ... }: {
    services = {
      avahi = {
        enable = true;
        openFirewall = true;
        nssmdns4 = true;
        settings.publish = {
          disable-publishing = false;
          disable-user-service-publishing = false;
          publish-addresses = true;
        };
      };

      printing = {
        enable = true;
        listenAddresses = [ "*:631" ];
        allowFrom = [ "all" ];
        browsing = true;
        browsed.enable = false;
        defaultShared = true;
        openFirewall = true;
        extraConf = ''
          ServerAlias *

          DefaultAuthType None

          <Location />
            Order allow,deny
            Allow all
          </Location>

          <Location /printers>
            Order allow,deny
            Allow all
          </Location>

          <Location /admin>
            Order allow,deny
            Allow all
            AuthType None
          </Location>

          <Location /admin/conf>
            Order allow,deny
            Allow all
            AuthType None
          </Location>
        '';
        drivers = with pkgs; [
          hplip
          cups-filters
          gutenprint
        ];
      };
    };
  };
}

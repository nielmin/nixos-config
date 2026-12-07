{ inputs, ... }: {
  flake.modules.nixos.caddy = { config, pkgs, ... }: {
    sops = {
      secrets = {
        "cf/liv_kimo_boo" = {
          sopsFile = ../../secrets/secrets.yaml;
        };
      };
      templates."caddy-env".content = ''
        CF_API_TOKEN=${config.sops.placeholder."cf/liv_kimo_boo"}
      '';
    };

    services.caddy = {
      enable = true;
      package = pkgs.caddy.withPlugins {
        plugins = [ "github.com/caddy-dns/cloudflare@v0.2.4" ];
        hash = "sha256-rpvV/CHi6aqTqJbMtoSDuOUIENkhOdXwbOiXtOkJEmw=";
      };
      virtualHosts."*.liv.kimo.boo".extraConfig = ''
        tls {
          dns cloudflare {env.CF_API_TOKEN}
          resolvers 1.1.1.1 8.8.8.8
        }

        @home host home.liv.kimo.boo
        handle @home {
          respond "home.liv.kimo.boo is working." 200
        }

        handle {
          respond "Service not found on this wildcard route." 404
        }
      '';

      virtualHosts."*.nuc.kimo.boo".extraConfig = ''
        tls {
          dns cloudflare {env.CF_API_TOKEN}
          resolvers 1.1.1.1 8.8.8.8
        }

        @octo host octo.nuc.kimo.boo
        handle @octo {
          reverse_proxy http://192.168.1.153:5000
        }

        handle {
          respond "Service not found on this wildcard route." 404
        }
      '';

      virtualHosts."*.siv.kimo.boo".extraConfig = ''
        tls {
          dns cloudflare {env.CF_API_TOKEN}
          resolvers 1.1.1.1 8.8.8.8
        }

        @qbit host qbit.siv.kimo.boo
        handle @qbit {
          reverse_proxy http://192.168.1.101:8081
        }

        @sync host sync.siv.kimo.boo
        handle @sync {
          reverse_proxy http://192.168.1.101:8384
        }

        handle {
          respond "Service not found on this wildcard route." 404
        }
      '';
    };

    systemd.services.caddy.serviceConfig.EnvironmentFile = [
      config.sops.templates."caddy-env".path
    ];

    networking.firewall.allowedTCPPorts = [
      80
      443
    ];
  };
}

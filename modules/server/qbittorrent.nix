{ inputs, ... }: {
  flake.modules.nixos.qbittorrent = { config, ... }: {
    services.qbittorrent = {
      enable = true;
      user = "${config.user.userName}";
      group = "${config.user.userName}";
      webuiPort = 8081;
      extraArgs = [ "--confirm-legal-notice" ];
      openFirewall = true;
    };
  };
}

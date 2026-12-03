{ inputs, ... }: {
  flake.modules.nixos.syncthing = { config, ... }: {
    networking.firewall.allowedTCPPorts = [ 8384 ];
    services = {
      syncthing = {
        enable = true;
        user = "${config.user.userName}";
        group = "${config.user.userName}";
        dataDir = "/home/${config.user.userName}";
        openDefaultPorts = true;
        guiAddress = "0.0.0.0:8384";
      };
    };
  };
}

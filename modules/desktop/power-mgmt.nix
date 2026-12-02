{ inputs, ... }: {
  flake.modules.nixos.power-mgmt = { pkgs, ... }: {
    services = {
      power-profiles-daemon.enable = true;
    };
  };
}

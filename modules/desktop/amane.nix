{ inputs, ... }: {
  flake-file.inputs.amane = {
    url = "github:MystiaFin/amane";
  };

  flake.modules.nixos.amane = { pkgs, ... }: {
    environment.systemPackages = [
      inputs.amane.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}

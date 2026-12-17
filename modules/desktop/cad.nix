{ inputs, ... }: {
  flake.modules.nixos.cad = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      freecad
      kicad
      orca-slicer
    ];
  };
}

{ inputs, ... }: {
  flake.modules.nixos.design = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      inkscape
    ];
  };
}

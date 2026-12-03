{ inputs, ... }: {
  flake.modules.nixos.services = { config, ... }: {
    imports = [
      inputs.self.modules.nixos.kanata
      inputs.self.modules.nixos.printing
      inputs.self.modules.nixos.restic
      inputs.self.modules.nixos.scanning
    ];
  };
}

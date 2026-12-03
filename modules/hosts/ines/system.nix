{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.nixosConfigurations.ines = inputs.nixpkgs.lib.nixosSystem {
    modules = with inputs.self.modules.nixos; [
      core
      ines
      settings

      daniel

      desktop
      cad
      design
      emulation
      gaming
      scanning
    ];
  };
}

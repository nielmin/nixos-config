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
      deploy-rs

      daniel

      kde-desktop
      cad
      gaming
      scanning
      syncthing
    ];
  };
}

{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.modules.nixos.liv-laptop = {
    services.fprintd.enable = true;
  };

  flake.nixosConfigurations.liv = inputs.nixpkgs.lib.nixosSystem {
    modules = with inputs.self.modules.nixos; [
      settings
      liv
      core
      daniel
      liv-laptop
      btrfs
      desktop
      impermanence
    ];
  };
}

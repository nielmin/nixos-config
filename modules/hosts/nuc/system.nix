{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.nixosConfigurations.nuc = inputs.nixpkgs.lib.nixosSystem {
    modules = with inputs.self.modules.nixos; [
      nuc
      settings
      core

      caddy
      octoprint
    ];
  };
}

{
  self,
  inputs,
  lib,
  ...
}:
{
    flake.nixosConfigurations.siv = inputs.nixpkgs.lib.nixosSystem {
      modules = with inputs.self.modules.nixos; [
        settings
        siv
        core
        daniel
      ];
    };
}

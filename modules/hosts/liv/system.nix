{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.modules.nixos.liv-laptop = {
    imports = with inputs.self.modules.nixos; [
      bluetooth
      powerManagement
      uinput
    ];
  };

  flake.nixosConfigurations.liv = inputs.nixpkgs.lib.nixosSystem {
    modules = with inputs.self.modules.nixos; [
      settings
      liv
      core
      daniel
      liv-laptop
      umbriel-desktop
      noctalia
      impermanence
      caddy
    ];
  };
}

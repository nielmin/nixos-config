{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.modules.nixos.vm-desktop = {
    imports = [
      (self.factory.vm-user {
        username = "vm-user";
        isAdmin = true;
      })
    ];
  };

  flake.nixosConfigurations.vm = inputs.nixpkgs.lib.nixosSystem {
    modules = with inputs.self.modules.nixos; [
      vm
      vm-desktop
      core
      settings

      umbriel-desktop
      noctalia
    ];
  };
}

{ inputs, self, ... }: {
  flake.wrappers.noctalia =
    {
      config,
      lib,
      wlib,
      ...
    }:
    {
      imports = [
        wlib.wrapperModules.noctalia
      ];
      settings = builtins.fromTOML (builtins.readFile ./settings.toml);
    };

  flake.modules.nixos.noctalia = {
    imports = [
      self.wrappers.noctalia.install
    ];
    wrappers.noctalia.enable = true;
  };
}

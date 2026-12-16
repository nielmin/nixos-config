{ inputs, self, ... }: {
  flake.wrappers.umbriel =
    { pkgs, wlib, ... }:
    {
      imports = [
        wlib.wrapperModules.umbriel
      ];
      "config.toml".path = ./config.toml;
    };

  flake.modules.nixos.umbriel = {
    imports = [
      self.wrappers.umbriel.install
    ];
    wrappers.umbriel.enable = true;
  };
}

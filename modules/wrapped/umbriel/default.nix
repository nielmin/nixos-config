{ inputs, self, ... }: {
  flake.wrappers.umbriel =
    {
      config,
      lib,
      wlib,
      ...
    }:
    {
      imports = [
        wlib.wrapperModules.umbriel
      ];
      "config.toml".path = ./config.toml;

      install.modules.nixos =
        { config, pkgs, ... }:
        let
          umbrielWrapped = config.wrappers.umbriel.wrapper;
        in
        {
          environment.systemPackages = with pkgs; [
            xdg-desktop-portal-umbriel
          ];
          services.displayManager.sessionPackages = [ umbrielWrapped ];
        };
    };

  flake.modules.nixos.umbriel = {
    imports = [
      self.wrappers.umbriel.install
    ];
    wrappers.umbriel.enable = true;
  };
}

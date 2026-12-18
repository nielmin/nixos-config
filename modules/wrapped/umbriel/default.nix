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
          xdg.portal = {
            enable = true;
            extraPortals = with pkgs; [
              xdg-desktop-portal-gtk
              xdg-desktop-portal-umbriel
            ];
            config.umbriel = {
              default = [ "umbriel" ];
              "org.freedesktop.impl.portal.Settings" = [ "gtk" ];
            };
          };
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

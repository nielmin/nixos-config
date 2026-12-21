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
            bibata-cursors
          ];

          programs.dconf = {
            enable = true;
            profiles.user.databases = [
              {
                settings."org/gnome/desktop/interface" = {
                  color-scheme = "prefer-dark";
                };
              }
            ];
          };
          xdg.portal = {
            enable = true;
            extraPortals = with pkgs; [
              glib
              gsettings-desktop-schemas

              xdg-desktop-portal-gtk
              xdg-desktop-portal-umbriel
            ];
            config.umbriel = {
              default = [
                "umbriel"
                "gtk"
              ];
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

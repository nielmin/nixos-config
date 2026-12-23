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

  flake.modules.nixos.noctalia = { pkgs, ... }: {
    imports = [
      self.wrappers.noctalia.install
    ];
    wrappers.noctalia.enable = true;

    programs.noctalia.recommendedServices.enable = true;

    environment.systemPackages = with pkgs; [
      adw-gtk3
      adwaita-icon-theme
      nwg-look
    ];
  };
}

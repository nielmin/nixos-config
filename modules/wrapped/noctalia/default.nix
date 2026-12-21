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
      colors = builtins.fromJSON (builtins.readFile ./custom.json);
      settings = builtins.fromTOML (builtins.readFile ./settings.toml);
    };

  flake.modules.nixos.noctalia = { pkgs, ... }: {
    imports = [
      self.wrappers.noctalia.install
    ];
    wrappers.noctalia.enable = true;

    environment.systemPackages = with pkgs; [
      adw-gtk3
      nwg-look
    ];
  };
}

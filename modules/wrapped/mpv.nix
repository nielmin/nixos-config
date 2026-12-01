{ inputs, self, ... }: {
  flake.wrappers.mpv = { pkgs, wlib, ... }: {
    imports = [ wlib.wrapperModules.mpv ];
    "mpv.conf".content = ''
      vo=gpu
      hwdec=auto
      keep-open=yes
      geometry=50%:50%
      autofit-larger=70%x70%
      save-position-on-quit
      volume=50
      volume-max=100
    '';
  };
  flake.modules.nixos.mpv =
    {
      config,
      pkgs,
      ...
    }:
    {
      imports = [
        self.wrappers.mpv.install
      ];
      wrappers.mpv.enable = true;
    };
}

{
  flake.modules.nixos.cli = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      curl
      dig
      wget

      bat
      bottom
      dix
      dua
      jq
      kbt
      ripgrep
      tree

      cryptsetup
      fzf

      _7zz
      unrar
      unzip

      wl-clipboard

      usbutils
      util-linux
      pciutils

      zigfetch
    ];

    programs.git = {
      enable = true;
      config = {
        init = {
          defaultBranch = "main";
          user.name = "Daniel H";
          user.email = "whadmia@gmail.com";
        };
      };
    };
  };
}

{ inputs, self, ... }:
{
  flake.wrappers.neovim = { pkgs, wlib, ... }: {
    imports = [ wlib.wrapperModules.neovim ];

    settings.config_directory = ./config;
    specs = {
      conform-nvim.data = pkgs.vimPlugins.conform-nvim;
      koda-nvim.data = pkgs.vimPlugins.koda-nvim;
      mini-nvim.data = pkgs.vimPlugins.mini-nvim;
      zk-nvim.data = pkgs.vimPlugins.zk-nvim;
    };
  };

  flake.modules.nixos.neovim =
    { config, pkgs, ... }:
    {
      imports = [
        self.wrappers.neovim.install
      ];
      wrappers.neovim.enable = true;

      environment = {
        systemPackages = with pkgs; [
          harper
          marksman
          zk
        ];
        variables = {
          EDITOR = "nvim";
          VISUAL = "nvim";
        };
      };
    };
}

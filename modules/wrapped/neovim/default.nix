{ inputs, self, ... }:
{
  flake.wrappers.neovim = { pkgs, wlib, ... }: {
    imports = [ wlib.wrapperModules.neovim ];

    settings.config_directory = ./config;
    specs = {
      conform-nvim = {
        data = pkgs.vimPlugins.conform-nvim;
        type = "fnl";
        config = ''
          ((. (require :conform) :setup)
            {:formatters_by_ft {:lua [:stylua]
              :go [:goimports :gofumpt]
              :zig [:zigfmt]}
            :default_format_opts {:lsp_format :fallback}
            :format_on_save {:timeout_ms 500}})
        '';
      };
      koda-nvim = {
        data = pkgs.vimPlugins.koda-nvim;
        type = "fnl";
        config = ''
          ((. (require :koda) :setup) {})
          (vim.cmd "colorscheme koda")
        '';
      };
      mini-nvim = {
        data = pkgs.vimPlugins.mini-nvim;
        type = "fnl";
        config = ''
          ((. (require :mini.statusline) :setup) {})
          ((. (require :mini.git) :setup) {})
          ((. (require :mini.diff) :setup) {})
          ((. (require :mini.completion) :setup) {})
          ((. (require :mini.snippets) :setup) {})
          ((. (require :mini.files) :setup) {})
          ((. (require :mini.comment) :setup) {})
          ((. (require :mini.pick) :setup) {})
        '';
      };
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

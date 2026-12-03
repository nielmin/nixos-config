{ self, ... }:
{
  flake.wrappers.fish =
    { pkgs, wlib, ... }:
    {
      imports = [ wlib.wrapperModules.fish ];
      flags."--no-config" = false;

      completionFiles = {
        "ghostty.fish".path = "${pkgs.ghostty}/share/fish/vendor_completions.d/ghostty.fish";
      };

      configFile.content = ''
        set -g fish_greeting
        set -g fish_color_autosuggestion brblack

        if test -d /home/daniel/.local/bin
          fish_add_path /home/daniel/.local/bin
        end

        function fish_prompt
          set -l last_status $status
          set -l stat

          if test $last_status -ne 0
            set stat (set_color red)"[$last_status]"(set_color normal)" "
          end

          string join "" -- $stat (set_color yellow) $hostname " " (set_color blue) (prompt_pwd --full-length-dirs 1) (set_color normal) " "
        end

        true
      '';
      abbreviations = {
        cat = "bat";
        ls = "ls --color=auto --group-directories-first";
        ll = "ls -ahl --color=auto --group-directories-first";
      };
    };

  flake.modules.nixos.fish = {
    imports = [
      self.wrappers.fish.install
    ];

    wrappers.fish.enable = true;
  };
}

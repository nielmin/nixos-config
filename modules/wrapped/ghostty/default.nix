{ inputs, self, ... }: {
  flake.wrappers.ghostty =
    { pkgs, wlib, ... }:
    let
      customThemes = pkgs.runCommand "ghostty-custom-themes" { } ''
        mkdir -p $out/ghostty/themes
        cp ${./themes} $out/ghostty/themes
      '';
    in
    {
      imports = [
        wlib.wrapperModules.ghostty
      ];
      env.XDG_CONFIG_DIRS.suffix = [ "${customThemes}" ];
      settings = {
        font-size = 16;
        font-family = "IoskeleyMonoTerm Nerd Font";
        font-family-bold = "IoskeleyMonoTerm Nerd Font";

        theme = "theme = dark:koda-dark,light:koda-light";
      };

    };
  flake.modules.nixos.ghostty = {
    imports = [
      self.wrappers.ghostty.install
    ];
    wrappers.ghostty.enable = true;
  };
}

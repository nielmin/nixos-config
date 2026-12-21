{ inputs, self, ... }: {
  flake.wrappers.ghostty =
    { pkgs, wlib, ... }:
    let
      kodaDark = pkgs.writeText "koda-dark" (builtins.readFile ./themes/koda-dark);
      kodaLight = pkgs.writeText "koda-light" (builtins.readFile ./themes/koda-light);
    in
    {
      imports = [
        wlib.wrapperModules.ghostty
      ];

      settings = {
        font-size = 16;
        font-family = "IoskeleyMonoTerm Nerd Font";
        font-family-bold = "IoskeleyMonoTerm Nerd Font";

        theme = "dark:${kodaDark},light:${kodaLight}";

        keybind = [
          "ctrl+shift+d=close_surface"
          "ctrl+alt+h=goto_split:left"
          "ctrl+alt+j=goto_split:down"
          "ctrl+alt+k=goto_split:up"
          "ctrl+alt+l=goto_split:right"
        ];

        shell-integration-features = "cursor,no-sudo,title,ssh-env,ssh-terminfo,path";
      };
    };

  flake.modules.nixos.ghostty = {
    imports = [
      self.wrappers.ghostty.install
    ];
    wrappers.ghostty.enable = true;
  };
}

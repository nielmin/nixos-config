{ inputs, ... }:
{
  flake-file.inputs.zestbay = {
    url = "github:lemonxah/zestbay/v1.5.2?dir=pkg/nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.zestbay =
    { lib, pkgs, ... }:
    let
      plugins =
        with pkgs;
        [
          calf
          deepfilternet
          lsp-plugins
          mda_lv2
          rubberband
          zam-plugins
        ]
        ++ lib.optionals pkgs.stdenv.hostPlatform.isx86 [
          x42-plugins
        ];
    in
    {
      environment.systemPackages = [
        inputs.zestbay.packages.${pkgs.stdenv.hostPlatform.system}.default
      ]
      ++ plugins;

      environment.sessionVariables = {
        LV2_PATH = lib.makeSearchPath "lib/lv2" plugins;
        LADSPA_PATH = lib.makeSearchPath "lib/ladspa" plugins;
      };
    };
}

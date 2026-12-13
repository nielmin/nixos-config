{ inputs, ... }: {
  flake.modules.nixos.pipewire = { pkgs, ... }: {

    environment.systemPackages = [
      inputs.zestbay.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    security.rtkit.enable = true;
    services = {
      pulseaudio.enable = false;
      pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };
    };
  };
}

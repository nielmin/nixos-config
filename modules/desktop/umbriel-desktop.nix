{
  inputs,
  ...
}:
{
  flake.modules.nixos.umbriel-desktop = { pkgs, ... }: {
    imports = with inputs.self.modules.nixos; [
      browsers
      fonts
      kanata
      multimedia
      pipewire
      power-mgmt
      printing
      restic
      scanning
      smb
      udev
      umbriel
    ];
    services = {
      displayManager.noctalia-greeter.enable = true;

      geoclue2.enable = true;
    };

    environment.systemPackages = with pkgs; [
      kdePackages.kdenlive
      kdePackages.koko
      kid3
      thunderbird
      supersonic
    ];

    programs = {
      localsend = {
        enable = true;
        openFirewall = true;
      };
      noctalia = {
        enable = true;
        recommendedServices.enable = true;
      };
    };
  };

  flake.modules.homeManager.umbriel-desktop = { pkgs, ... }: {
    imports = with inputs.self.modules.homeManager; [
      multimedia
    ];
  };
}

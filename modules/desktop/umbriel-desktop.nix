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
      displayManager.airlock.enable = true;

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
      umbriel.enable = true;

      localsend = {
        enable = true;
        openFirewall = true;
      };
    };
  };
  flake.modules.homeManager.kde-desktop = { pkgs, ... }: {
    imports = with inputs.self.modules.homeManager; [
      multimedia
    ];
  };
}

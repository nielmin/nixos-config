{
  inputs,
  ...
}:
{
  flake.modules.nixos.nuc =
    {
      config,
      lib,
      pkgs,
      modulesPath,
      ...
    }:
    {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
        inputs.self.modules.nixos.nuc-disk
        inputs.self.modules.nixos.cpu-intel
        inputs.self.modules.nixos.gfx-intel
        inputs.quadlet-nix.nixosModules.quadlet
      ];

      hardware.facter.reportPath = ./facter.json;

      boot = {
        kernelPackages = pkgs.linuxPackages_latest;
        kernelModules = [ ];
        extraModulePackages = [ ];
      };

      boot.initrd.availableKernelModules = [
        "xhci_pci"
        "ahci"
        "usb_storage"
        "sd_mod"
      ];

      environment.systemPackages = with pkgs; [
        cyme
      ];

      networking.hostName = "nuc";
      networking = {
        useDHCP = false;
        bridges = {
          "br0" = {
            interfaces = [ "eth0" ];
          };
        };
        interfaces = {
          "br0".useDHCP = true;
        };
        firewall = {
          trustedInterfaces = [ "br0" ];
          allowedTCPPorts = [
            80
            443
            8443
            8080
          ];
        };
      };
      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    };
}

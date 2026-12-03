{
  self,
  inputs,
  lib,
  ...
}:
{
  flake.nixosConfigurations.siv = inputs.nixpkgs.lib.nixosSystem {
    modules = with inputs.self.modules.nixos; [
      siv
      daniel
      core
      settings

      caddy
      printing
      qbittorrent
      restic
      restic-repo-emi
      smb
      smb-server
      syncthing
    ];
  };
}

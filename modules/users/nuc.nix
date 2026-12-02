{
  inputs,
  lib,
  self,
  ...
}:
let
  user = "nuc";
in
{
  flake.modules = lib.mkMerge [
    (self.factory.user "${user}" true)
    {
      nixos.${user} = { config, ... }: {
        sops.secrets."users/${user}" = {
          key = "users/${user}";
          neededForUsers = true;
        };

        users = {
          mutableUsers = true;
          users."${user}" = {
            hashedPasswordFile = config.sops.secrets."users/${user}".path;
            group = user;
            openssh.authorizedKeys.keys = [
              "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEr1KZ+SFRgEcIwCLWMp4bUnyJYtEgUSsR9nBHWR6/Vh daniel@ines"
            ];
            extraGroups = [
              "dialout"
              "networkmanager"
              "video"
              "wheel"
            ];
          };
          groups.${user} = { };
        };
      };
    }
  ];
}

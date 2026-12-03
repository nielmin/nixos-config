{ inputs, self, ... }:
{
  flake.modules.nixos.deploy-rs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      deploy-rs
    ];

    # Target machine configuration (e.g., sudoers for deployment user)
    security.sudo.extraRules = [
      {
        users = [ "daniel" ];
        commands = [
          {
            command = "ALL";
            options = [ "NOPASSWD" ];
          }
        ];
      }
    ];
  };

  flake.deploy.nodes = {
    ines = {
      hostname = "localhost";
      sshUser = "daniel";
      profiles.system = {
        user = "root";
        path = inputs.deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.ines;
      };
    };

    nuc = {
      hostname = "nuc";
      sshUser = "nuc";
      profiles.system = {
        user = "root";
        path = inputs.deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.nuc;
      };
    };

    siv = {
      hostname = "siv";
      sshUser = "daniel";
      profiles.system = {
        user = "root";
        path = inputs.deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.siv;
      };
    };
  };

  perSystem = { system, ... }: {
    checks = inputs.deploy-rs.lib.${system}.deployChecks self.deploy;
  };
}

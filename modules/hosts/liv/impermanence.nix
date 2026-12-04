{
  inputs,
  ...
}:
{
  flake.modules.nixos.impermanence =
    { utils, ... }:
    let
      disk = "/dev/disk/by-partuuid/49ab11f6-400a-4d5b-b2ab-e8f26474dd88";
    in
    {
      imports = [
        inputs.impermanence.nixosModules.impermanence
      ];

      fileSystems."/persist".neededForBoot = true;

      boot.initrd.systemd.services.wipe-root = {
        unitConfig.DefaultDependencies = false;
        serviceConfig.Type = "oneshot";
        wantedBy = [ "initrd.target" ];
        description = "Wipe btrfs root subvolume to a pristine state";
        before = [ "sysroot.mount" ];
        requires = [
          "${utils.escapeSystemdPath disk}.device"
        ];
        after = [
          "${utils.escapeSystemdPath disk}.device"
          "local-fs-pre.target"
        ];

        script = ''
          mkdir -p /btrfs_tmp
          mount -o subvolid=5 ${disk} /btrfs_tmp
          trap 'umount /btrfs_tmp' EXIT

          if [[ -e /btrfs_tmp/@root ]]; then
            mkdir -p /btrfs_tmp/old_roots

            timestamp=$(date --date="@$(stat -c %Y /btrfs_tmp/@root)" "+%Y-%m-%d_%H:%M:%S")

            # Never move into an existing archive
            dst="/btrfs_tmp/old_roots/$timestamp"; n=0
            while [[ -e "$dst" ]]; do n=$((n + 1)); dst="/btrfs_tmp/old_roots/$timestamp.$n"; done
            mv -T /btrfs_tmp/@root "$dst"
            # Put the old root back if a new one can't be created
            btrfs subvolume create /btrfs_tmp/@root || { mv -T "$dst" /btrfs_tmp/@root; exit 1; }
          else
            btrfs subvolume create /btrfs_tmp/@root
          fi

          # Prune last, only subvolume, and never fail the boot over it
          while IFS= read -r -d "" i; do
            if btrfs subvolume show "$i" >/dev/null 2>&1; then
              btrfs subvolume delete --recursive "$i" || echo "wipe-root: could not delete $i" >&2
            fi
          done < <(find /btrfs_tmp/old_roots -mindepth 1 -maxdepth 1 -mtime +30 -print0 2>/dev/null)
        '';
      };

      environment.persistence."/persist" =
        let
          user = "daniel";
        in
        {
          hideMounts = true;
          directories = [
            "/etc/NetworkManager/system-connections"
            "/var/log"
            "/var/lib/bluetooth"
            "/var/lib/nixos"
            "/var/lib/systemd/coredump"
          ];

          files = [
            "/etc/machine-id"
            "/etc/ssh/ssh_host_ed25519_key"
            "/etc/ssh/ssh_host_ed25519_key.pub"
          ];

          users.${user} = {
            directories = [
              "Downloads"
              "Documents"
              "Music"
              "Pictures"
              "Videos"
              {
                directory = ".ssh";
                mode = "0700";
              }
              "nixos-config"
              "tmp"
              ".config"
              ".mozilla"
              ".local/share"
              ".local/state/wireplumber"
              ".steam"
              ".thunderbird"
            ];
          };
        };
    };
}

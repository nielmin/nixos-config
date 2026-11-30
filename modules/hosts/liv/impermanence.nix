{ inputs, lib, ... }:
{
  flake.modules.nixos.impermanence = {
    imports = [
      inputs.impermanence.nixosModules.impermanence
    ];

    fileSystems."/persist".neededForBoot = true;

    boot.initrd.systemd.services.rollback = {
      description = "Rollback Btrfs root subvolume to a pristine state";
      wantedBy = [ "initrd.target" ];
      after = [ "dev-disk-by\\x2dpartlabel-disk\\x2dmain\\x2droot.device" ];
      before = [ "sysroot.mount" ];
      unitConfig.DefaultDependencies = "no";
      serviceConfig.Type = "oneshot";
      script = ''
        mkdir -p /btrfs_tmp
        mount -o subvol=/ /dev/disk/by-partlabel/disk-main-root /btrfs_tmp

        mkdir -p /btrfs_tmp/old_roots

        if [[ -e /btrfs_tmp/@root ]]; then
          timestamp=$(date --date="@$(stat -c %Y /btrfs_tmp/@root)" "+%Y-%m-%d_%H:%M:%S")
          mv /btrfs_tmp/@root "/btrfs_tmp/old_roots/$timestamp"
        fi

        delete_subvolume_recursively() {
          local target="$1"
          [[ -e "$target" ]] || return 0

          local rel_target="''${target#/btrfs_tmp/}"
          while IFS= read -r subvol_rel; do
            [[ -n "$subvol_rel" ]] && delete_subvolume_recursively "/btrfs_tmp/$subvol_rel"
          done < <(btrfs subvolume list -o "$target" | awk -v prefix="$rel_target/" '
            {
              path = $0
              sub(/^.* path /, "", path)
              if (index(path, prefix) == 1) print path
            }
          ')

          btrfs subvolume delete "$target"
        }

        for old in /btrfs_tmp/old_roots/*; do
          [[ -e "$old" ]] || continue
          if find "$old" -maxdepth 0 -mtime +30 | grep -q .; then
            delete_subvolume_recursively "$old"
          fi
        done

        btrfs subvolume create /btrfs_tmp/@root
        umount /btrfs_tmp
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
            ".local/share/direnv"
            ".local/share/fish"
            ".local/share/Steam"
            ".steam"
            ".thunderbird"
          ];
        };
      };
  };
}

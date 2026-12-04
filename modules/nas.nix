{ pkgs, ... }:

# TrueNAS at 192.168.178.10: SMB share on /nas and Syncthing.
{
  environment.systemPackages = [ pkgs.cifs-utils ];

  fileSystems."/nas" = {
    device = "//192.168.178.10/Share-SMB";
    fsType = "cifs";
    options = [
      "credentials=/root/smb-secrets" # username/password, kept out of the repo
      "uid=1000"                      # files belong to oso …
      "gid=100"                       # … and group users, so they are writable
      "vers=3.1.1"                    # modern, encrypted SMB

      "x-systemd.automount"           # mount on first access …
      "noauto"                        # … not at boot
      "x-systemd.idle-timeout=60"     # unmount after 60 s unused
      "x-systemd.device-timeout=5s"   # don't hang if the NAS is off
      "x-systemd.mount-timeout=5s"
    ];
  };

  # Syncthing: syncs ~/KeePass with the NAS, home network / WireGuard only
  services.syncthing = {
    enable = true;
    user = "oso";
    group = "users";
    dataDir = "/home/oso";
    configDir = "/home/oso/.config/syncthing";
    settings = {
      options = {
        globalAnnounceEnabled = false; # no public discovery servers
        relaysEnabled = false;         # no public relays
        natEnabled = false;            # no UPnP port opening
        localAnnounceEnabled = true;
        urAccepted = -1;               # no usage statistics
      };
      devices."oso-NAS" = {
        id = "XGC2ICN-E7MCZEV-7A3TNQK-KASCIGW-HWBR3IO-WDQVKTC-5QN7VJP-YCIDMQS";
        addresses = [ "tcp://192.168.178.10:20978" ];
      };
    };
  };
}

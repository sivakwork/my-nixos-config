{ config, projectLib, hostName, lib, ... }:
let 
  mkIfHost = projectLib.mkif_host;
in {
  # Implement Grub later

  boot = {
    kernelParams = [
      "nowatchdog"
      "nmi_watchdog=0"
    ];
    loader.efi.canTouchEfiVariables = true;
    loader.grub =  {
        enable = (hostName == "vps");
        device = "/dev/vda"; # "nodev" is used for UEFI
    };
    loader.systemd-boot = lib.mkIf (hostName == "server" || hostName == "node" || hostName == "edge" || hostName == "nixos") {
      enable = true;
      configurationLimit = 5;
    };
    loader.timeout = 0;
  };
  boot.initrd.systemd.network.wait-online.enable = false;
  systemd.network.wait-online.enable = false;
}

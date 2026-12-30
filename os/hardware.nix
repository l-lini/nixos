{
  config,
  lib,
  pkgs,
  hostId,
  modulesPath,
  ...
}:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  # boot = {
  #   kernelModules = [ "kvm-intel" ];
  #   extraModulePackages = [ ];
  # };

  boot = {
    supportedFilesystems = [ "zfs" ];
    initrd = {
      systemd.dbus.enable = true;
      checkJournalingFS = false;
    };
  };

  services.zfs = {
    autoSnapshot.enable = true;
    autoScrub.enable = true;
  };

  networking.hostId = hostId; # lower-case 8 digit hexadecimal number used by zfs

  fileSystems."/stay".neededForBoot = true;
  swapDevices = [ ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}

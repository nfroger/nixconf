{ config, nixos-hardware, ... }:

{
  # Thinkpad X220

  imports = [
    ../../../profiles/core.nix
    ../../../profiles/laptop.nix

    # `common-cpu-intel-sandy-bridge` was dropped upstream (nixos-hardware#992);
    # it was just cpu-only + the generic intel GPU module, with the two
    # Sandy Bridge specific knobs set below.
    nixos-hardware.nixosModules.common-cpu-intel-cpu-only
    nixos-hardware.nixosModules.common-gpu-intel
    nixos-hardware.nixosModules.common-pc-laptop
    nixos-hardware.nixosModules.common-pc-laptop-ssd
  ];

  boot.initrd.availableKernelModules = [
    "ehci_pci"
    "ahci"
    "usb_storage"
    "sd_mod"
    "sdhci_pci"
  ];
  boot.initrd.kernelModules = [
    "dm-snapshot"
    "dm-crypt"
  ];
  boot.kernelModules = [
    "kvm-intel"
    "tp_smapi"
  ];
  boot.extraModulePackages = with config.boot.kernelPackages; [ tp_smapi ];
  hardware.enableRedistributableFirmware = true;

  # Enables RC6, RC6p and RC6pp; the last two are Sandy Bridge only.
  boot.kernelParams = [ "i915.enable_rc6=7" ];
  hardware.intelgpu.vaapiDriver = "intel-vaapi-driver";

  networking.hostName = "ceres";

  boot.initrd.luks.devices = {
    cryptlvm = {
      device = "/dev/disk/by-uuid/80e74efd-3642-4db1-9676-ca4e980aa34a";
    };
  };

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/528715cd-f12c-4322-b112-ecdd85bcb9b0";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/D724-0A5B";
    fsType = "vfat";
  };

  swapDevices = [{ device = "/dev/disk/by-uuid/a7bda4f2-1adf-4146-9129-63dc2b3ebb62"; }];

  services.udev.extraHwdb = ''
    touchpad:i8042:*
     LIBINPUT_MODEL_LENOVO_X220_TOUCHPAD_FW81=1
  '';

  system.stateVersion = "21.05";
}

{...}: {
  fileSystems."/mnt/issd" = {
    device = "/dev/disk/by-label/ISSD";
    fsType = "ext4";
  };
}

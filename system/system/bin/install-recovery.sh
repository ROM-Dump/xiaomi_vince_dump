#!/system/bin/sh
if ! applypatch --check EMMC:/dev/block/bootdevice/by-name/recovery:20867072:ad3a693d752f7e0fb4012287f68efdc0388d1d11; then
  applypatch --bonus /system/etc/recovery-resource.dat \
          --patch /system/recovery-from-boot.p \
          --source EMMC:/dev/block/bootdevice/by-name/boot:11538432:33cf8bed47a1ed4d20776c384abbadda65a30e26 \
          --target EMMC:/dev/block/bootdevice/by-name/recovery:20867072:ad3a693d752f7e0fb4012287f68efdc0388d1d11 && \
      log -t recovery "Installing new recovery image: succeeded" || \
      log -t recovery "Installing new recovery image: failed"
else
  log -t recovery "Recovery image already installed"
fi

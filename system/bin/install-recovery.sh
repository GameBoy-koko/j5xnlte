#!/system/bin/sh
if ! applypatch -c EMMC:/dev/block/bootdevice/by-name/recovery:13909292:f72f58e06884129565a795cb26c9e21ddd3b53f8; then
  applypatch EMMC:/dev/block/bootdevice/by-name/boot:12129576:e24b109332e2e4dc5481a1aece4dba744c763cce EMMC:/dev/block/bootdevice/by-name/recovery f72f58e06884129565a795cb26c9e21ddd3b53f8 13909292 e24b109332e2e4dc5481a1aece4dba744c763cce:/system/recovery-from-boot.p && log -t recovery "Installing new recovery image: succeeded" || log -t recovery "Installing new recovery image: failed"
else
  log -t recovery "Recovery image already installed"
fi

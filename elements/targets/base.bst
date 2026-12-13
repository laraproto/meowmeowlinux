kind: stack

depends:
  # Bare Base
  - groups/minimum.bst
  - pkgs/systemd.bst
  - pkgs/dbus.bst
  - pkgs/dbus-broker.bst
  - pkgs/alus.bst
  - pkgs/linux/kernel.bst
  - pkgs/shadow.bst
  - pkgs/mesa.bst
  - pkgs/tzdata.bst
  - pkgs/networkmanager.bst
  - pkgs/fwupd.bst
  - pkgs/ca-certificates.bst
  - targets/config.bst
  - pkgs/dracut.bst
  - pkgs/initramfs.bst
  - pkgs/live-uki.bst

  # Filesystems
  - pkgs/btrfs-progs.bst
  - pkgs/xfsprogs.bst
  - pkgs/dosfstools.bst
  - pkgs/mtools.bst
  - pkgs/erofs-utils.bst
  - pkgs/zfs.bst
  - pkgs/lvm.bst
  #- pkgs/samba.bst

  # Utils
  - pkgs/openssh.bst
  - pkgs/sudo.bst
  - pkgs/kmod.bst
  - pkgs/fastfetch.bst
  - pkgs/man-db.bst
  - pkgs/man-pages.bst
  - pkgs/less.bst
  - pkgs/grep.bst
  - pkgs/findutils.bst
  - pkgs/diffutils.bst
  - pkgs/iproute2.bst
  - pkgs/iputils.bst
  - pkgs/strace.bst
  - pkgs/dmidecode.bst
  - pkgs/nano.bst
  - pkgs/which.bst
  - pkgs/procps-ng.bst
  #- pkgs/psmisc.bst
  #- pkgs/pciutils.bst
  #- pkgs/lm-sensors.bst
  - pkgs/samba.bst

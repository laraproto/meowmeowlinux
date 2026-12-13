kind: manual

build-depends:
  - filename:
      - groups/initramfs.bst
    config:
      location: /initrd
  - pkgs/findutils.bst
  - pkgs/cpio.bst
  - groups/minimum.bst
  - pkgs/zstd.bst

sources:
  - kind: local
    path: files/create-temp-overlay.sh
  - kind: local
    path: files/create-temp-overlay.service

config:
  configure-commands:
    - |
      mkdir -pv sys
      mkdir -pv proc
      mkdir -pv dev
      mkdir -pv run
      mkdir -pv etc
      ln -sv usr/lib lib
      ln -sv usr/lib lib64
      ln -sv usr/bin bin
      ln -sv usr/bin sbin
      mkdir -pv sysroot
  build-commands:
    - |
      cp -rav /initrd/usr usr
    - |
      mv create-temp-overlay.sh usr/lib
      mv create-temp-overlay.service usr/lib/systemd/system
      mkdir -pv usr/lib/systemd/system/initrd-switch-root.target.wants
      ln -sv usr/lib/systemd/system/create-temp-overlay.service usr/lib/systemd/system/initrd-switch-root.target.wants/create-temp-overlay.service
    - |
      # Trim the fat
      rm -rv usr/share/man
      rm -rv usr/share/doc
      rm -rv usr/share/info
      rm -rv usr/include
      rm -rv usr/lib/locale
      rm -rv usr/share/locale
      rm -rv usr/src
      rm -v usr/lib/*.a
    - |
      ln -sv usr/bin/init init
    - |
      mv usr/lib/os-release usr/lib/initrd-release
      ln -sv ../usr/lib/initrd-release etc/initrd-release
    - |
      # Remove systemd junk that does *NOT* need to be in the initramfs
      rm -v usr/bin/systemd-{nspawn,vmspawn,sysext}
      rm -v usr/bin/{resolvectl,machinectl}
      rm -v usr/lib/systemd/systemd-{resolved,networkd,sysupdate,sysupdated,machined,portabled}
      rm -rv usr/lib/systemd/boot/efi
    - |
      # Remove kernel modules unneeded for a live initramfs
      rm -rv usr/lib/modules/*/kernel/net/{ceph,bluetooth,sunrpc,nfc}
      rm -rv usr/lib/modules/*/kernel/arch/x86/kvm
      rm -rv usr/lib/modules/*/kernel/drivers/{net,gpu}
      rm -rv usr/lib/modules/*/kernel/fs/{f2fs,nfs,squashfs,ecryptfs,ntfs3,hfs,nfsd,}
  install-commands:
    - |
      mkdir -pv %{install-root}/boot
      find . | cpio --create --verbose --format=newc > %{install-root}/boot/initramfs
      zstd %{install-root}/boot/initramfs -12
    - |
      rm %{install-root}/boot/initramfs
      mv %{install-root}/boot/initramfs.zst %{install-root}/boot/initramfs

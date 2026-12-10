kind: autotools

sources:
  - kind: git_repo
    url: gitlab:lvmteam/lvm2
    track: v2_*_*

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/systemd.bst
  - pkgs/dbus.bst
  - pkgs/python.bst
  - pkgs/libnvme.bst
  - pkgs/xfsprogs.bst
  - pkgs/python/pyudev.bst
  - pkgs/python/dbus.bst

variables:
  conf-local: --enable-dbus-service --enable-notify-dbus
  build-dir: .

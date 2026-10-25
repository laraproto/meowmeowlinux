kind: meson

sources:
  - kind: git_repo
    url: github:linux-nvme/libnvme
    track: v*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst

depends:
  - pkgs/dbus-broker.bst

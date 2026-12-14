kind: meson

sources:
  - kind: git_repo
    url: fdo:mesa/libdrm
    track: libdrm-*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/systemd-stage1.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/libpciaccess.bst

variables:
  meson-local: -D udev=true

kind: autotools

sources:
  - kind: git_repo
    url: github:libusb/libusb
    track: v*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst

depends:
  - pkgs/systemd.bst

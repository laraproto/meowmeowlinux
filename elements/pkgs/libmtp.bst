kind: autotools

sources:
  - kind: git_repo
    url: github:libmtp/libmtp
    track: v*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/libtool.bst
  - pkgs/automake.bst
  - pkgs/gettext.bst
  - pkgs/pkgconf.bst

depends:
  - groups/minimum.bst
  - pkgs/libusb.bst

environment:
  ACLOCAL_PATH: /usr/share/gettext/m4

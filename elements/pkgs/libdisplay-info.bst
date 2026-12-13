kind: meson

sources:
  - kind: git_repo
    url: fdo:emersion/libdisplay-info
    track: 0.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/hwdata.bst

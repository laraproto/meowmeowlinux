kind: meson

sources:
  - kind: git_repo
    url: fdo-git:libevdev/libevdev
    track: libevdev-*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/check.bst
  - pkgs/pkgconf.bst
  - pkgs/doxygen.bst

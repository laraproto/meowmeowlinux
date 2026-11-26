kind: meson

sources:
  - kind: git_repo
    url: fdo-git:libinput/libinput
    track: 1.*
    exclude:
      - 1.*.9*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst

depends:
  - groups/minimum.bst
  - pkgs/systemd.bst
  - pkgs/libevdev.bst
  - pkgs/mtdev.bst
  - pkgs/libwacom.bst

variables:
  meson-local: >-
    -D tests=false
    -D debug-gui=false

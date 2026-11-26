kind: meson

sources:
  - kind: git_repo
    url: github:linuxwacom/libwacom
    track: libwacom-*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/libevdev.bst
  - pkgs/libgudev.bst
  - pkgs/libxml2.bst

variables:
  meson-local: -D tests=disabled

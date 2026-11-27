kind: meson

sources:
  - kind: git_repo
    url: fdo-git:glvnd/libglvnd
    track: v1.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst
  - pkgs/libx11.bst
  - pkgs/libxext.bst

variables:
  meson-local: >-
    -D x11=enabled
    -D glx=enabled

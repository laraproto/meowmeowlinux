kind: meson

sources:
  - kind: git_repo
    url: github:pygobject/pycairo
    track: v*.*.*

build-depends:
  - pkgs/meson.bst
  - groups/autotools.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/python.bst
  - pkgs/cairo.bst

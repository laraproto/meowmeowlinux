kind: meson

sources:
  - kind: git_repo
    url: fdo-git:mobile-broadband/libqmi
    track: "*.*.*"

build-depends:
  - pkgs/meson.bst
  - groups/autotools.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/gobject-introspection.bst
  - pkgs/libgudev.bst
  - pkgs/libmbim.bst

variables:
  meson-local: -D qrtr=false -D man=false -D bash_completion=false

kind: meson

sources:
  - kind: git_repo
    url: gnome:GNOME/gdk-pixbuf
    track: 2.*
    exclude:
      - 2.9*

build-depends:
  - groups/autotools.bst
  - pkgs/gtk-doc.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst
  - pkgs/meson.bst
  - pkgs/rust.bst

depends:
  - pkgs/glib.bst
  - pkgs/shared-mime-info.bst
  - pkgs/libpng.bst

variables:
  # libpng is intentionally enabled, upstream bug
  meson-local: >-
    -D builtin_loaders=none
    -D glycin=disabled
    -D tiff=disabled
    -D jpeg=disabled
    -D gif=disabled
    -D tests=false
    -D man=false

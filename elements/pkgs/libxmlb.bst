kind: meson

sources:
  - kind: git_repo
    url: github:hughsie/libxmlb
    track: 0.*

build-depends:
  - pkgs/meson.bst
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/glib.bst
  - pkgs/diffutils.bst

variables:
  meson-local: -D gtkdoc=false

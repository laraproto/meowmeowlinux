kind: meson

sources:
  - kind: git_repo
    url: fdo:xdg/desktop-file-utils
    track: 0.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/glib.bst

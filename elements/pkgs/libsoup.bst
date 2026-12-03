kind: meson

sources:
  - kind: git_repo
    url: gnome:GNOME/libsoup
    track: 3.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/glib.bst
  - pkgs/nghttp2.bst
  - pkgs/sqlite.bst
  - pkgs/libpsl.bst
  - pkgs/glib-networking.bst

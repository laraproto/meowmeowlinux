kind: meson

sources:
  - kind: git_repo
    url: gnome:GNOME/json-glib
    track: 1.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/gtk-doc.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/glib.bst

kind: meson

sources:
  - kind: git_repo
    url: gnome-git:GNOME/pango
    track: 1.*

build-depends:
  - pkgs/meson.bst
  - groups/autotools.bst
  - pkgs/gtk-doc.bst
  - pkgs/glib.bst
  - pkgs/freetype2.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/cairo.bst
  - pkgs/fribidi.bst
  - pkgs/harfbuzz.bst

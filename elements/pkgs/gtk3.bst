kind: meson

sources:
  - kind: git_repo
    url: gnome:GNOME/gtk
    track: 3.2*
  - kind: git_repo
    url: gnome:GNOME/atk
    track: master
    directory: subprojects/atk

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst
  - pkgs/gtk-doc.bst

depends:
  - pkgs/pango.bst
  - pkgs/libepoxy.bst
  - pkgs/glib.bst
  - pkgs/gdk-pixbuf.bst
  - pkgs/fribidi.bst
  - pkgs/harfbuzz.bst
  - pkgs/librsvg.bst
  - pkgs/libffi.bst
  - pkgs/libpng.bst
  - pkgs/libxml2.bst
  - pkgs/zlib.bst
  - pkgs/freetype2.bst
  - pkgs/fontconfig.bst
  - pkgs/expat.bst
  - pkgs/libxkbcommon.bst
  - pkgs/tinysparql.bst
  - pkgs/libxi.bst
  - pkgs/at-spi2-core.bst

variables:
  meson-local: >-
    -D broadway_backend=true
    -D gtk_doc=false
    -D tracker3=true

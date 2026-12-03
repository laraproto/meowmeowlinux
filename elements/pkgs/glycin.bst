kind: meson

sources:
  - kind: git_repo
    url: gnome:GNOME/glycin
    track: 2.*
  - kind: cargo
    url: "cargo:"

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/rust.bst
  - pkgs/pkgconf.bst
  - pkgs/gettext.bst
  - pkgs/gdk-pixbuf-stage1.bst

depends:
  - pkgs/fontconfig.bst
  - pkgs/glib.bst
  - pkgs/libseccomp.bst
  - pkgs/libheif.bst
  - pkgs/librsvg.bst
  - pkgs/libjxl.bst

variables:
  meson-local: -D libglycin-gtk4=false -D vapi=false -D tests=false

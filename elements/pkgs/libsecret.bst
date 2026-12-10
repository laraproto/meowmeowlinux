kind: meson

sources:
  - kind: git_repo
    url: gnome:GNOME/libsecret
    track: 0.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst
  - pkgs/gi-docgen.bst

depends:
  - groups/minimum.bst
  - pkgs/glib.bst
  - pkgs/gpg.bst

variables:
  meson-local: -D vapi=false -D manpage=false

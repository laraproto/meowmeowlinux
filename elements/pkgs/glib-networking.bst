kind: meson

sources:
  - kind: git_repo
    url: gnome:GNOME/glib-networking
    track: 2.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/gnutls.bst
  - pkgs/glib.bst

variables:
  meson-local: -D libproxy=disabled -D gnome_proxy=disabled

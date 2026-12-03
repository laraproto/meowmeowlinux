kind: meson

sources:
  - kind: git_repo
    url: gnome:GNOME/at-spi2-core
    track: 2.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/glib.bst
  - pkgs/dbus.bst
  - pkgs/systemd.bst

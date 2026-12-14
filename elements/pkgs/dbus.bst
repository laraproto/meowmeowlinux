kind: meson

sources:
  - kind: git_repo
    url: fdo:dbus/dbus
    track: dbus-*

build-depends:
  - groups/autotools.bst
  - pkgs/linux/headers.bst
  - pkgs/glib.bst
  - pkgs/systemd-stage1.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst

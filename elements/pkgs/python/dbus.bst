kind: meson

sources:
  - kind: git_repo
    url: fdo:dbus/dbus-python
    track: dbus-python-*.*.*

build-depends:
  - groups/python.bst
  - pkgs/meson.bst
  - pkgs/gcc.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/dbus.bst
  - pkgs/systemd.bst
  - pkgs/glib.bst

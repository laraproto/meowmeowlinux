kind: meson

sources:
  - kind: git_repo
    url: fdo:accountsservice/accountsservice
    track: "*.*.*"

build-depends:
  - pkgs/gcc.bst
  - pkgs/meson.bst
  - pkgs/git.bst
  - pkgs/pkgconf.bst
  - pkgs/gettext.bst
  - pkgs/vala.bst

depends:
  - pkgs/polkit.bst
  - pkgs/glib.bst
  - pkgs/libxcrypt.bst
  - pkgs/systemd.bst
  - pkgs/json-c.bst
  - pkgs/dbus.bst

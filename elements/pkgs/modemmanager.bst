kind: meson

sources:
  - kind: git_repo
    url: fdo-git:mobile-broadband/ModemManager
    track: "*.*.*"

build-depends:
  - pkgs/meson.bst
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/bash-completion.bst
  - pkgs/gettext.bst

depends:
  - pkgs/libxslt.bst
  - pkgs/libgudev.bst
  - pkgs/gobject-introspection.bst
  - pkgs/libmbim.bst
  - pkgs/libqmi.bst
  - pkgs/polkit.bst
  - pkgs/dbus.bst

variables:
  meson-local: -D qrtr=false

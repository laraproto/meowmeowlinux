kind: meson

sources:
  - kind: git_repo
    url: fdo-git:mobile-broadband/libmbim
    track: "*.*.*"

build-depends:
  - pkgs/meson.bst
  - groups/autotools.bst
  - pkgs/gobject-introspection.bst
  - pkgs/glib.bst
  - pkgs/pkgconf.bst
  - pkgs/bash-completion.bst
  - pkgs/help2man.bst

variables:
  conf-local: -D bash_completion=false

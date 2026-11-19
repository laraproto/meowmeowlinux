kind: autotools

sources:
  - kind: git_repo
    url: gnome-git:GNOME/vala
    track: "*.*.*"

build-depends:
  - groups/autotools.bst
  - pkgs/vala-bootstrap.bst

depends:
  - pkgs/gobject-introspection.bst

variables:
  conf-local: --disable-valadoc

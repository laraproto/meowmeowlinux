kind: autotools

sources:
  - kind: tar
    url: gnome-dl:vala/0.56/vala-0.56.19.tar.xz

build-depends:
  - groups/autotools.bst
  - pkgs/flex.bst
  - pkgs/bison.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/glib.bst

variables:
  conf-local: --disable-valadoc

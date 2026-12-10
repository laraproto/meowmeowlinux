kind: autotools

sources:
  - kind: gnu
    name: guile

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/diffutils.bst
  - pkgs/findutils.bst
  - pkgs/gettext.bst

depends:
  - pkgs/gperf.bst
  - pkgs/libunistring.bst
  - pkgs/libffi.bst
  - pkgs/bdw-gc.bst
  - pkgs/ncurses.bst

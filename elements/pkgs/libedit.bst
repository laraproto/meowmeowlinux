kind: autotools

sources:
  - kind: tar
    url: thrysoee:editline/libedit-20260512-3.1.tar.gz
  - kind: patch
    path: patches/libedit/ncurses-wide-fix.patch

build-depends:
  - groups/autotools.bst
  - pkgs/diffutils.bst
  - pkgs/findutils.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst

depends:
  - pkgs/ncurses.bst

config:
  configure-commands:
    (<):
      - rm ./configure

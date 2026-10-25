kind: autotools

sources:
  - kind: git_repo
    url: github:thom311/libnl
    track: libnl3*_*_*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/flex.bst
  - pkgs/bison.bst
  - pkgs/check.bst
  - pkgs/pkgconf.bst

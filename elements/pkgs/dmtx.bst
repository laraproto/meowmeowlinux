kind: autotools

sources:
  - kind: git_repo
    url: github:dmtx/libdmtx
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst

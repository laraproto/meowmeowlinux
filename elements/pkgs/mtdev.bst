kind: autotools

sources:
  - kind: git_repo
    url: bitmath:mtdev.git
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst

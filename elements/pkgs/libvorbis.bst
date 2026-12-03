kind: autotools

sources:
  - kind: git_repo
    url: xiph:vorbis
    track: v*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst

depends:
  - pkgs/libogg.bst

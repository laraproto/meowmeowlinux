kind: cmake

sources:
  - kind: git_repo
    url: github:exiv2/exiv2
    track: v*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst

depends:
  - pkgs/zlib.bst
  - pkgs/expat.bst
  - pkgs/gettext.bst
  - pkgs/brotli.bst
  - pkgs/libinih.bst

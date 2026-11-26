kind: cmake

sources:
  - kind: git_repo
    url: qt:qt/qtshadertools
    track: v6*
    exclude:
      - v*-*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst

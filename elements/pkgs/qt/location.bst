kind: cmake

sources:
  - kind: git_repo
    url: qt:qt/qtlocation
    track: v6*
    exclude:
      - v*-*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/qt/positioning.bst

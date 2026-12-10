kind: cmake

sources:
  - kind: git_repo
    url: github:qcoro/qcoro
    track: v*

build-depends:
  - pkgs/cmake.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/websockets.bst
  - pkgs/qt/declarative.bst

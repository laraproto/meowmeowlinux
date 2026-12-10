kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/prison
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/multimedia.bst
  - pkgs/kde/kwindowsystem.bst
  - pkgs/qrencode.bst
  - pkgs/dmtx.bst
  - pkgs/zxing.bst

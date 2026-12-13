kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kiconthemes
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/kde/ksvg.bst
  - pkgs/kde/kwidgetsaddons.bst
  - pkgs/kde/breeze-icons.bst

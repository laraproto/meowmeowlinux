kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kcompletion
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kcodecs.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kwidgetsaddons.bst

kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/knotifications
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - groups/python.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kconfig.bst
  - pkgs/libcanberra.bst
  - pkgs/python/pyside6.bst

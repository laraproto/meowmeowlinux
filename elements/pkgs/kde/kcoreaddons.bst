kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kcoreaddons
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - groups/python.bst
  - pkgs/qt/tools.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/python/shiboken.bst
  - pkgs/python/pyside6.bst

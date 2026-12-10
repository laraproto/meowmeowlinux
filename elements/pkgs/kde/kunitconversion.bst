kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kunitconversion
    track: v6.*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - groups/python.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/python/pyside6.bst
  - pkgs/kde/ki18n.bst

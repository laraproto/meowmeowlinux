kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kstatusnotifieritem
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/qt/tools.bst
  - groups/python.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/kde/kwindowsystem.bst
  - pkgs/python/pyside6.bst

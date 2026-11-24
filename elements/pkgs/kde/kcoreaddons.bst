kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kcoreaddons
    track: v6*

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/kde/qt.bst
  - pkgs/python/shiboken.bst

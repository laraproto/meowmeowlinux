kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kxmlgui
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - groups/python.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/kde/kglobalaccel.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kitemviews.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kconfigwidgets.bst
  - pkgs/kde/kiconthemes.bst

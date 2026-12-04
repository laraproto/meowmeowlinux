kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/knotifyconfig
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/kde/kcompletion.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kio.bst
  - pkgs/kde/kconfigwidgets.bst
  - pkgs/kde/kxmlgui.bst

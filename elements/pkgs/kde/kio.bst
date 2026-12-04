kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kio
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
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kservice.bst
  - pkgs/kde/solid.bst
  - pkgs/kde/kcrash.bst
  - pkgs/kde/kwindowsystem.bst
  - pkgs/kde/kbookmarks.bst
  - pkgs/kde/kcolorscheme.bst
  - pkgs/kde/kcompletion.bst
  - pkgs/kde/kiconthemes.bst
  - pkgs/kde/kitemviews.bst
  - pkgs/kde/kjobwidgets.bst
  - pkgs/kde/kdbusaddons.bst

kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/ktexteditor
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
  - pkgs/qt/speech.bst
  - pkgs/kde/karchive.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kguiaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kio.bst
  - pkgs/kde/kparts.bst
  - pkgs/kde/sonnet.bst
  - pkgs/kde/syntax-highlighting.bst
  - pkgs/kde/kauth.bst

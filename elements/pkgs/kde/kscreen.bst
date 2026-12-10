kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/kscreen
    track: v6*

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kdbusaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kcmutils.bst
  - pkgs/kde/ksvg.bst
  - pkgs/kde/kxmlgui.bst
  - pkgs/kde/kcrash.bst
  - pkgs/kde/libkscreen.bst
  - pkgs/kde/libplasma.bst
  - pkgs/kde/kitemmodels.bst
  - pkgs/kde/plasma5support.bst
  - pkgs/kde/layer-shell-qt.bst
  - pkgs/wayland-protocols.bst
  - pkgs/kde/layer-shell-qt.bst

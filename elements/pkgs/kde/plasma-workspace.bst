kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/plasma-workspace
    track: v6.*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/location.bst
  - pkgs/qt/svg.bst
  - pkgs/qt/qcoro.bst
  - pkgs/kde/karchive.bst
  - pkgs/kde/kauth.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kcrash.bst
  - pkgs/kde/kdbusaddons.bst
  - pkgs/kde/kglobalaccel.bst
  - pkgs/kde/kguiaddons.bst
  - pkgs/kde/kholidays.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kiconthemes.bst
  - pkgs/kde/kidletime.bst
  - pkgs/kde/kitemmodels.bst
  - pkgs/kde/kcmutils.bst
  - pkgs/kde/kio.bst
  - pkgs/kde/knewstuff.bst
  - pkgs/kde/knotifications.bst
  - pkgs/kde/kpackage.bst
  - pkgs/kde/kparts.bst
  - pkgs/kde/krunner.bst
  - pkgs/kde/ksvg.bst
  - pkgs/kde/ktextwidgets.bst
  - pkgs/kde/kcolorscheme.bst
  - pkgs/kde/kdeclarative.bst
  - pkgs/kde/kded.bst
  - pkgs/kde/prison.bst
  - pkgs/kde/kstatusnotifieritem.bst
  - pkgs/kde/ktexteditor.bst
  - pkgs/kde/kwallet.bst
  - pkgs/kde/libplasma.bst
  - pkgs/kde/kwayland.bst
  - pkgs/kde/plasma-activities-stats.bst
  - pkgs/kde/kscreen.bst

kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/plasma-activities-stats
    track: v6.*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/kde/plasma-activities.bst

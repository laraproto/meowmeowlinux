kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kuserfeedback
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/kde/kio.bst

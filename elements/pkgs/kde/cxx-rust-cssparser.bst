kind: cmake

sources:
  - kind: git_repo
    url: kde:libraries/cxx-rust-cssparser
    track: v*
  - kind: cargo
    url: "cargo:"
    directory: rust

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/rust.bst
  - pkgs/corrosion.bst

depends:
  - pkgs/qt/base.bst

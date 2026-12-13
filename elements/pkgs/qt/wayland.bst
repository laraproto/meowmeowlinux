kind: cmake

sources:
  - kind: git_repo
    url: qt:qt/qtwayland
    track: v6*
    exclude:
      - v*-*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst
  - pkgs/vulkan-headers.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/qt/svg.bst
  - pkgs/wayland.bst
  - pkgs/libxkbcommon.bst

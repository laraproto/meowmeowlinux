kind: cmake

sources:
  - kind: git_repo
    url: github:AppImageCommunity/libappimage
    track: v*.*.*

build-depends:
  - pkgs/cmake.bst
  - pkgs/automake.bst
  - groups/autotools.bst
  - pkgs/libtool.bst
  - pkgs/patch.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/desktop-file-utils.bst
  - pkgs/cairo.bst
  - pkgs/librsvg.bst
  - pkgs/squashfuse.bst
  - pkgs/xz.bst
  - pkgs/xdg-utils.bst
  - pkgs/libarchive.bst

variables:
  cmake-local: -D USE_SYSTEM_SQUASHFUSE=ON -D USE_SYSTEM_XZ=ON D USE_SYSTEM_XDGUTILS=ON -D USE_SYSTEM_LIBARCHIVE=ON

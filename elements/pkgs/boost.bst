kind: cmake

sources:
  - kind: tar
    url: github:boostorg/boost/releases/download/boost-1.92.0/boost-1.92.0-cmake.tar.xz

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst

depends:
  - pkgs/python.bst
  - pkgs/which.bst
  - pkgs/icu.bst

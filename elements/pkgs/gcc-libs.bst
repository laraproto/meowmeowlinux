kind: filter

build-depends:
  - pkgs/gcc-base.bst

runtime-depends:
  - pkgs/glibc.bst

config:
  include:
    - libs

  include-orphans: False

kind: filter

build-depends:
  - pkgs/gcc-base.bst

runtime-depends:
  - pkgs/glibc.bst
  - pkgs/binutils.bst
  - pkgs/zlib.bst
  - pkgs/gmp.bst
  - pkgs/mpfr.bst
  - pkgs/mpc.bst
  - pkgs/zstd.bst
  - pkgs/fs.bst
  - pkgs/gcc-libs.bst

config:
  exclude:
    - libs

  include-orphans: True

kind: filter

build-depends:
  - pkgs/linux/base.bst

runtime-depends:
  - pkgs/linux/headers.bst
  - pkgs/linux/kernel.bst

config:
  include:
    - devel

  include-orphans: False

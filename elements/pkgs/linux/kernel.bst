kind: filter

build-depends:
  - pkgs/linux/base.bst

runtime-depends:
  - pkgs/kmod.bst
  - pkgs/linux/headers.bst
  - groups/minimum.bst
  - pkgs/findutils.bst

config:
  exclude:
    - devel

  include-orphans: True

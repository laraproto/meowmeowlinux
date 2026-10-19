kind: autotools

build-depends:
  - groups/minimum.bst
  - pkgs/m4.bst
  - groups/autotools.bst
  - pkgs/gmp.bst
  # TODO: Next world rebuild
  # - pkgs/findutils.bst
  # - pkgs/diffutils.bst

sources:
  - kind: gnu
    name: libtool

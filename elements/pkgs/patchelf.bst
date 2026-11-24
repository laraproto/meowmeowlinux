kind: autotools

sources:
  - kind: git_repo
    url: github:nixos/patchelf
    track: 0.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst

depends:
  - groups/minimum.bst

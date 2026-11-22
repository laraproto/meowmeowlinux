kind: meson

sources:
  - kind: git_repo
    url: github:fribidi/fribidi
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst

variables:
  meson-local: -D docs=false

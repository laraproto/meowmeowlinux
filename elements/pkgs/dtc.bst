kind: meson

sources:
  - kind: git_repo
    url: gitlab:qemu-project/dtc
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/flex.bst
  - pkgs/pkgconf.bst
  - pkgs/bison.bst

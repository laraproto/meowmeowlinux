kind: autotools

sources:
  - kind: git_repo
    url: github:akheron/jansson
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst

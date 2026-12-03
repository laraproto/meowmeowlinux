kind: autotools

sources:
  - kind: git_repo
    url: github:nghttp2/nghttp2
    track: v1.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst

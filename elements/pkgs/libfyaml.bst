kind: autotools

sources:
  - kind: git_repo
    url: github:pantoniou/libfyaml
    track: v*
    exclude:
      - v*-*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/libyaml.bst
  - pkgs/blake3.bst

environment:
  CFLAGS: "-D_POSIX_C_SOURCE=200112L"

variables:
  conf-local: --disable-static

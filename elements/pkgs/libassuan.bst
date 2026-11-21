kind: autotools

sources:
  - kind: git_repo
    url: github:gpg/libassuan
    track: libassuan-*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst

depends:
  - pkgs/libgpg-error.bst

variables:
  conf-local: --disable-doc

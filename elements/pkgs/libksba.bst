kind: autotools

sources:
  - kind: git_repo
    url: github:gpg/libksba
    track: libksba-*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libgpg-error.bst
  - pkgs/bison.bst

variables:
  conf-local: --disable-doc

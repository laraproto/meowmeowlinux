kind: autotools

sources:
  - kind: git_repo
    url: github:gpg/libgpg-error
    track: libgpg-error-*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/gettext.bst

variables:
  conf-local: --disable-doc

kind: autotools

sources:
  - kind: git_repo
    url: github:gpg/gnupg
    track: gnupg-2.4.*
    exclude:
      - gnupg-*-base

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/gettext.bst
  - pkgs/tar.bst

depends:
  - pkgs/libassuan.bst
  - pkgs/libgpg-error.bst
  - pkgs/npth.bst
  - pkgs/libgcrypt.bst
  - pkgs/libksba.bst
  - pkgs/bzip2.bst

variables:
  conf-local: >-
    --disable-doc 
    --enable-maintainer-mode 
    --disable-all-tests

environment:
  TAR_OPTIONS: --no-same-owner

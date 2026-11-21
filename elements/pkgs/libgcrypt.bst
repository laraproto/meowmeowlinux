kind: autotools

sources:
  - kind: tar
    url: gnupg-dl:gcrypt/libgcrypt/libgcrypt-1.12.4.tar.bz2

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libgpg-error.bst

variables:
  conf-local: --disable-padlock-support --disable-static

kind: autotools

sources:
  - kind: git_repo
    url: github:gpg/gpgme
    track: gpgme-*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/git.bst
  - pkgs/texinfo.bst

depends:
  - pkgs/libassuan.bst
  - pkgs/libgpg-error.bst
  - pkgs/gpg.bst

variables:
  conf-local: --disable-doc

config:
  install-commands:
    (>):
      - |
        rm %{install-root}/usr/share/info/dir

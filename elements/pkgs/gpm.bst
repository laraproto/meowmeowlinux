kind: autotools

sources:
  - kind: git_repo
    url: github:telmich/gpm
    track: master

build-depends:
  - groups/autotools.bst
  - pkgs/libtool.bst

variables:
  conf-local: ac_cv_path_emacs=no

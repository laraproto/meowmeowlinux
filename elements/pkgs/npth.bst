kind: autotools

sources:
  - kind: git_repo
    url: github:gpg/npth
    track: npth-*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst

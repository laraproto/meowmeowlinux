kind: autotools

sources:
  - kind: git_repo
    url: github:scop/bash-completion
    track: "*.*.*"

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst

depends:
  - pkgs/bash.bst

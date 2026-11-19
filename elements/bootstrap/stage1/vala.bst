kind: autotools

(@):
  - elements/bootstrap/common.yml

sources:
  - kind: git_repo
    url: gnome-git:GNOME/vala
    track: "*.*.*"

build-depends:
  - bootstrap/stage1/independent.bst
  - bootstrap/stage1/fdo.bst:bootstrap/pcre2.bst
  - bootstrap/stage1/fdo.bst:components/vala.bst

variables:
  conf-local: --disable-valadoc
  build-dir: .

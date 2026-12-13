kind: autotools

sources:
  - kind: git_repo
    url: github:libimobiledevice/libtatsu
    track: 1.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/git.bst
  - pkgs/which.bst
  - pkgs/pkgconf.bst

depends:
  - groups/minimum.bst

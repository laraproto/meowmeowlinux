kind: autotools

sources:
  - kind: git_repo
    url: github:libimobiledevice/libimobiledevice-glue
    track: 1.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/which.bst
  - pkgs/git.bst
  - pkgs/pkgconf.bst
  - pkgs/libtool.bst

depends:
  - pkgs/libplist.bst

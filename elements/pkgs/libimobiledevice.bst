kind: autotools

sources:
  - kind: git_repo
    url: github:libimobiledevice/libimobiledevice
    track: 1.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/git.bst
  - pkgs/which.bst
  - pkgs/pkgconf.bst

depends:
  - groups/minimum.bst
  - pkgs/libplist.bst
  - pkgs/bzip2.bst
  - pkgs/libusbmuxd.bst
  - pkgs/libtatsu.bst

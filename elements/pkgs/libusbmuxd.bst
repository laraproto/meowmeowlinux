kind: autotools

sources:
  - kind: git_repo
    url: github:libimobiledevice/libusbmuxd
    track: 2.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/which.bst
  - pkgs/git.bst
  - pkgs/pkgconf.bst
  - pkgs/libtool.bst
  - pkgs/findutils.bst

depends:
  - pkgs/bzip2.bst
  - pkgs/libplist.bst
  - pkgs/libimobiledevice-glue.bst

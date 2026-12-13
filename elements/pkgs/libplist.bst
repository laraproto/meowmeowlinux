kind: autotools

sources:
  - kind: git_repo
    url: github:libimobiledevice/libplist
    track: "*.*.*"

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/pkgconf.bst
  - pkgs/libxml2.bst
  - pkgs/which.bst
  - pkgs/git.bst
  - pkgs/libtool.bst
  - pkgs/tar.bst

depends:
  - groups/minimum.bst
  - pkgs/glib.bst
  - pkgs/python.bst
  - pkgs/bzip2.bst

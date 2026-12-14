kind: autotools

sources:
  - kind: git_repo
    url: github:containers/fuse-overlayfs
    track: v*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/pkgconf.bst
  - pkgs/diffutils.bst
  - pkgs/go-md2man.bst

depends:
  - pkgs/libfuse.bst

kind: make

sources:
  - kind: git_repo
    url: github:podman-container-tools/podman
    track: v*
    exclude:
      - v*-*

build-depends:
  - groups/autotools.bst
  - pkgs/go.bst
  - pkgs/pkgconf.bst
  - pkgs/python.bst
  - pkgs/findutils.bst

depends:
  - pkgs/conmon.bst
  - pkgs/crun.bst
  - pkgs/gpgme.bst
  - pkgs/libseccomp.bst
  - pkgs/netavark.bst
  - pkgs/passt.bst
  - pkgs/fuse-overlayfs.bst

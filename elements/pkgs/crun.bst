kind: autotools

sources:
  - kind: git_repo
    url: github:containers/crun
    track: 1.*
  - kind: git_module
    path: libocispec
    url: github:containers/libocispec
  - kind: git_repo
    directory: libocispec/image-spec
    url: github:opencontainers/image-spec
    track: main
  - kind: git
    directory: libocispec/runtime-spec
    url: github:opencontainers/runtime-spec
    track: main

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/python.bst
  - pkgs/libcap-ng.bst
  - pkgs/git.bst
  - pkgs/diffutils.bst
  - pkgs/findutils.bst
  - pkgs/gperf.bst

depends:
  - pkgs/json-c.bst
  - pkgs/libcap.bst
  - pkgs/libseccomp.bst
  - pkgs/systemd.bst

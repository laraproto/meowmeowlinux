kind: make

sources:
  - kind: git_repo
    url: github:libbpf/libbpf
    track: libbpf-*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/elfutils.bst

config:
  build-commands:
    - |
      pushd src
      %{make}
  install-commands:
    - |
      pushd src
      %{make-install}
    - |
      mv %{install-root}/usr/lib64 %{install-root}/usr/lib

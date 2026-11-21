kind: autotools

sources:
  - kind: git_repo
    url: kernel:network/iproute2/iproute2.git
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/libtirpc.bst
  - pkgs/elfutils.bst
  - pkgs/libcap.bst
  - pkgs/bison.bst
  - pkgs/flex.bst
  - pkgs/findutils.bst

depends:
  - pkgs/libbpf.bst

variables:
  build-dir: .

config:
  configure-commands:
    - ./configure --prefix=%{prefix} --color=auto
  install-commands:
    (>):
      - mkdir -pv %{install-root}/usr/bin
      - mv %{install-root}/sbin/* %{install-root}/usr/bin/.
      - rmdir %{install-root}/sbin

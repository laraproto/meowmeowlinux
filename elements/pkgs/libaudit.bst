kind: autotools

sources:
  - kind: git_repo
    url: github:linux-audit/audit-userspace
    track: v*.*.*
    exclude:
      - "*-*"

build-depends:
  - groups/autotools.bst
  - pkgs/linux/headers.bst
  - pkgs/systemd-stage1.bst
  - pkgs/autoconf.bst
  - pkgs/automake.bst
  - pkgs/m4.bst
  - pkgs/diffutils.bst
  - pkgs/pkgconf.bst
  - pkgs/openssl3.bst
  - pkgs/libtool.bst
  - pkgs/findutils.bst
  - pkgs/swig.bst

depends:
  - pkgs/libcap-ng.bst

variables:
  conf-local: >-
    --disable-zos-remote

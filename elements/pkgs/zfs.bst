kind: autotools

sources:
  - kind: git_repo
    url: github:openzfs/zfs
    track: zfs-2.*.*
    exclude:
      - zfs-*.99
      - zfs-*rc*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/linux/devel.bst
  - pkgs/findutils.bst

depends:
  - pkgs/linux/kernel.bst
  - pkgs/systemd.bst
  - pkgs/zlib.bst
  - pkgs/util-linux.bst
  - pkgs/libtirpc.bst
  - pkgs/elfutils.bst

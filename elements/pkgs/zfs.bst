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

config:
  install-commands:
    (>):
      - |
        mkdir -pv %{install-root}/usr/{bin,lib}
        mv -v %{install-root}/sbin/* %{install-root}/usr/bin/
        mv -v %{install-root}/lib/* %{install-root}/usr/lib/
        rmdir %{install-root}/{lib,sbin}
      - |
        rm -r %{install-root}/usr/share/zfs/{test-runner,zfs-tests}
      # WORLD REBUILD: This should be a gcc thing, not a zfs thing!
      - |
        cp -av /usr/lib/libatomic* %{install-root}/usr/lib/

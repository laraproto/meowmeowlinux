kind: autotools
description: Required by NFTables for additional functionality

sources:
  - kind: git_repo
    url: netfilter:iptables
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/automake.bst
  - pkgs/pkgconf.bst

depends:
  - groups/minimum.bst
  - pkgs/nftables.bst

  #config:
#install-commands:
#- |
#      install -Dt %{install-root}%{libdir}/systemd/system {arp,eb}tables.service

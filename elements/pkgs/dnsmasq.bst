kind: make

sources:
  - kind: git_repo
    url: thekelleys:dnsmasq.git
    track: v*
    exclude:
      - v*test*
      - v*rc*

build-depends:
  - pkgs/make.bst
  - pkgs/grep.bst
  - pkgs/gcc.bst

depends:
  - groups/minimum.bst

config:
  install-commands:
    (>):
      - |
        mkdir -pv %{install-root}/usr/bin
        mv -v %{install-root}/usr/sbin/* %{install-root}/usr/bin/
        rmdir -v %{install-root}/usr/sbin

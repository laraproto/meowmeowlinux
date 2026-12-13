kind: make

sources:
  - kind: git_repo
    url: github:hramrach/lm-sensors
    track: V*-*-*

build-depends:
  - groups/autotools.bst
  - pkgs/bison.bst
  - pkgs/flex.bst

depends:
  - groups/minimum.bst
  - pkgs/dmidecode.bst

runtime-depends:
  - pkgs/perl.bst

config:
  install-commands:
    (>):
      - |
        mv -v %{install-root}/usr/sbin/* %{install-root}/usr/bin/.
        rmdir -v %{install-root}/usr/sbin

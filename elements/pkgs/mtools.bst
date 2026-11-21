kind: autotools

sources:
  - kind: gnu
    name: mtools

build-depends:
  - groups/autotools.bst
  - pkgs/texinfo.bst

config:
  install-commands:
    (>):
      - |
        rm %{install-root}/usr/share/info/dir

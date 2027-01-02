kind: manual

sources:
  - kind: local
    path: files/hooks
    directory: hooks

depends:
  - groups/minimum.bst

config:
  install-commands:
    - |
      mkdir -pv %{install-root}/usr/share/alus/
      mv -v hooks %{install-root}/usr/share/alus/hooks
      chmod 755 %{install-root}/usr/share/alus/hooks/*.sh

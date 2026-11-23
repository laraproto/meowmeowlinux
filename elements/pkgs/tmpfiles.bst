kind: manual

sources:
  - kind: local
    path: files/tmpfiles.conf

depends:
  - groups/minimum.bst

config:
  install-commands:
    - |
      install -vD tmpfiles.conf %{install-root}%{libdir}/tmpfiles.d/meowmeowlinux.conf

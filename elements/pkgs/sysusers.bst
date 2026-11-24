kind: manual

sources:
  - kind: local
    path: files/sysusers

build-depends:
  - groups/minimum.bst

config:
  install-commands:
    - |
      mkdir -pv %{install-root}%{libdir}/sysusers.d/
      mv * %{install-root}%{libdir}/sysusers.d/

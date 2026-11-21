kind: manual

sources:
  - kind: local
    path: files/pam.d

build-depends:
  - groups/minimum.bst

config:
  install-commands:
    - |
      mkdir -pv %{install-root}/usr/lib/pam.d
      cp -rv * %{install-root}/usr/lib/pam.d/.

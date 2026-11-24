kind: manual

sources:
  - kind: local
    path: files/systemd-preset

depends:
  - groups/minimum.bst

config:
  install-commands:
    - |
      install -vD systemd-preset %{install-root}/usr/lib/systemd/system-preset/90-meowmeowlinux.preset

kind: manual

sources:
  - kind: local
    path: files/ssh/sshd.service
  - kind: local
    path: files/ssh/sshd_config

depends:
  - groups/minimum.bst

config:
  install-commands:
    - |
      install -vDm 644 sshd.service %{install-root}%{libdir}/systemd/system/sshd.service
      install -vD sshd_config %{install-root}%{datadir}/factory/etc/ssh/sshd_config.d/meowmeowlinux.conf

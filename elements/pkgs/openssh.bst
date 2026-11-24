kind: autotools

sources:
  - kind: tar
    url: openbsd:OpenSSH/portable/openssh-10.6p1.tar.gz

build-depends:
  - groups/autotools.bst

depends:
  - pkgs/linux-pam.bst
  - pkgs/openssl3.bst
  - pkgs/libedit.bst

variables:
  conf-local: >-
    --with-pid-dir=/run
    --with-privsep-path=/usr/share/empty.sshd
    --with-pam
  sysconfdir: /etc/ssh

# TODO: SSHD needs sensible default configuration.

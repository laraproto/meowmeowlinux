kind: manual
description: This should ONLY ever be used as a build dependency.

build-depends:
  - groups/autotools.bst

config:
  install-commands:
    - mkdir -pv %{install-root}/etc
    - echo "root:x:0:0:root:/root:/bin/sh" > %{install-root}/etc/passwd

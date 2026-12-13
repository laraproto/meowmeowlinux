kind: make

sources:
  - kind: git_repo
    url: openldap:openldap/openldap
    track: LMDB_*.*.*
    directory: ldap

build-depends:
  - groups/autotools.bst

config:
  configure-commands:
    - |
      cp -rav ldap/libraries/liblmdb/.* .
      cp -rav ldap/libraries/liblmdb/* .

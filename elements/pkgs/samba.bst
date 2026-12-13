kind: autotools

sources:
  - kind: git_repo
    url: samba:samba.git
    track: samba-4.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/libxslt.bst
  - pkgs/bison.bst
  - pkgs/flex.bst

depends:
  - groups/minimum.bst
  - pkgs/python.bst
  - pkgs/libtirpc.bst
  - pkgs/gnutls.bst
  # TODO - pkgs/openldap.bst
  - pkgs/lmdb.bst
  - pkgs/gpgme.bst
  - pkgs/jansson.bst
  - pkgs/perl/parse-yapp.bst
  - pkgs/libarchive.bst
  - pkgs/dbus.bst
  - pkgs/libunistring.bst
  - pkgs/systemd.bst

variables:
  build-dir: .
  conf-local: --enable-fhs --without-ldap --without-ads --without-ad-dc --without-regedit --systemd-install-services # TODO

sandbox:
  build-uid: 1000
  build-gid: 1000

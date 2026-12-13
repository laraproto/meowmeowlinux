kind: autotools

sources:
  - kind: git_repo
    url: gitlab:gnutls/gnutls
    track: "*.*.*"
  - kind: git_module
    path: gnulib
    url: savannah:gnulib.git
  - kind: git_module
    url: gitlab:gnutls/cligen.git
    path: cligen

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/python.bst
  - pkgs/libtool.bst
  - pkgs/gettext.bst
  - pkgs/texinfo.bst
  - pkgs/tar.bst
  - pkgs/gzip.bst
  - pkgs/git.bst
  - pkgs/perl.bst
  - pkgs/libunistring.bst # TODO: WORLD REBUILD This needs to be a runtime dep aswell
  - pkgs/bison.bst
  - pkgs/patch.bst
  - pkgs/findutils.bst
  - pkgs/gperf.bst
  - pkgs/gtk-doc.bst
  - pkgs/pkgconf.bst
  - pkgs/libev.bst
  - pkgs/passwd.bst

depends:
  - pkgs/nettle.bst
  - pkgs/libtasn.bst
  - pkgs/p11-kit.bst
  - pkgs/libidn2.bst

variables:
  autogen: ./bootstrap --skip-po --no-git --gnulib-srcdir=gnulib && rm -r devel
  conf-local: --without-included-libtasn1

config:
  install-commands:
    (>):
      - rm %{install-root}/usr/share/info/dir

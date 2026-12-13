kind: autotools

sources:
  - kind: git_repo
    url: github:curl/curl
    track: curl-*_*_*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/m4.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst
  - pkgs/diffutils.bst

depends:
  - pkgs/libpsl.bst
  - pkgs/zstd.bst
  - pkgs/zlib.bst
  - pkgs/libssh.bst
  - pkgs/brotli.bst
  - pkgs/nghttp2.bst
  - pkgs/openssl3.bst

variables:
  conf-local: --with-openssl --with-ca-bundle=/etc/ssl/cert.pem
